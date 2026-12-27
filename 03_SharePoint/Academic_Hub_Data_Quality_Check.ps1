# Academic Operations Hub - Data quality check
# Run in an existing PnP PowerShell connection to the Operations Hub.
# This script reads records only. It does not update SharePoint or send emails.

param(
    [string]$ExportPath
)

$ErrorActionPreference = 'Stop'
$web = Get-PnPWeb
if ($web.Title -ne 'Operations Hub') {
    throw "Connect to the Operations Hub before running this check."
}

function Read-Register {
    param([string]$Name, [string[]]$Fields)

    Get-PnPListItem -List $Name -Fields $Fields -PageSize 100 |
        ForEach-Object {
            $row = @{ ItemId = $_.Id }
            foreach ($column in $Fields) {
                $value = $_.FieldValues[$column]
                if ($value -is [Microsoft.SharePoint.Client.FieldLookupValue]) {
                    $value = $value.LookupId
                }
                $row[$column] = $value
            }
            [PSCustomObject]$row
        }
}

$issues = [System.Collections.Generic.List[object]]::new()

function Add-Issue {
    param([string]$Check, [string]$Records, [string]$Finding)
    $issues.Add([PSCustomObject]@{
        Check = $Check
        Records = $Records
        Finding = $Finding
    })
}

function Read-Number {
    param($Value)
    if ($null -eq $Value -or "$Value" -eq '') {
        throw 'Numeric value missing'
    }
    # Calculated SharePoint columns may include a type prefix.
    $text = "$Value" -replace '^[^;]+;#', ''
    return [decimal]::Parse($text, [System.Globalization.CultureInfo]::InvariantCulture)
}

Write-Host "Reading operational registers..." -ForegroundColor Cyan

$invitations = @(Read-Register 'Recruitment Invitations' @(
    'Title','CandidateLink','CampaignLink','AvailabilityResponse','InvitationDate','ResponseDate'
))
$campaigns = @(Read-Register 'Recruitment Campaigns' @(
    'Title','OpeningDate','ResponseDeadline','ResponsesReceived'
))
$sessions = @(Read-Register 'Teaching Sessions' @(
    'Title','SessionStart','SessionEnd','StaffLink','RoomLink'
))
$training = @(Read-Register 'Training Register' @(
    'Title','CandidateLink','AcademicYear','TrainingType','TrainingStatus','CompletionVerified','CompletionDate'
))
$delivery = @(Read-Register 'Teaching Delivery' @(
    'Title','CandidateLink','AcademicYear','DeliveryStatus','DeliveryVerified','PayableHours'
))
$payments = @(Read-Register 'Teaching Payments' @(
    'Title','DeliveryLink','PayableHours','HourlyRate','GrossAmount'
))

# 1. Duplicate recruitment invitations: one candidate per campaign.
$invitations | Where-Object { $_.CandidateLink -and $_.CampaignLink } |
    Group-Object CandidateLink, CampaignLink |
    Where-Object Count -gt 1 | ForEach-Object {
        Add-Issue 'Duplicate invitation' ($_.Group.Title -join ', ') 'Same candidate and campaign appear more than once.'
    }

# 2. Timetable checks: back-to-back bookings do not overlap.
$validSessions = @()
foreach ($session in $sessions) {
    if (!$session.SessionStart -or !$session.SessionEnd -or
        ([datetime]$session.SessionStart -ge [datetime]$session.SessionEnd)) {
        Add-Issue 'Session dates' $session.Title 'Start/end time missing or invalid.'
    } else {
        $validSessions += $session
    }
}
for ($i = 0; $i -lt $validSessions.Count; $i++) {
    for ($j = $i + 1; $j -lt $validSessions.Count; $j++) {
        $a = $validSessions[$i]
        $b = $validSessions[$j]
        $overlap = ([datetime]$a.SessionStart -lt [datetime]$b.SessionEnd) -and
                   ([datetime]$b.SessionStart -lt [datetime]$a.SessionEnd)
        if ($overlap) {
            if ($a.StaffLink -and $a.StaffLink -eq $b.StaffLink) {
                Add-Issue 'Staff conflict' "$($a.Title), $($b.Title)" 'Same staff member allocated to overlapping sessions.'
            }
            if ($a.RoomLink -and $a.RoomLink -eq $b.RoomLink) {
                Add-Issue 'Room conflict' "$($a.Title), $($b.Title)" 'Same room allocated to overlapping sessions.'
            }
        }
    }
}

# 3. Campaign totals and response dates.
# A response is recorded as Available, Partially Available or Unavailable.
foreach ($campaign in $campaigns) {
    $related = @($invitations | Where-Object { $_.CampaignLink -eq $campaign.ItemId })
    $responded = @($related | Where-Object {
        $_.AvailabilityResponse -in @('Available','Partially Available','Unavailable')
    })
    # Only responses are reconciled here; sent invitations need a separate status rule.
    try {
        $stored = Read-Number $campaign.ResponsesReceived
        if ($stored -ne $responded.Count) {
            Add-Issue 'Campaign response count' $campaign.Title "Stored: $stored; source responses: $($responded.Count)."
        }
    } catch {
        Add-Issue 'Campaign response count' $campaign.Title 'Stored response count is missing or invalid.'
    }
    foreach ($invitation in $responded) {
        if (!$invitation.ResponseDate) {
            Add-Issue 'Response date' $invitation.Title 'Response recorded without a date.'
        } elseif (($campaign.OpeningDate -and ([datetime]$invitation.ResponseDate -lt [datetime]$campaign.OpeningDate)) -or
                  ($campaign.ResponseDeadline -and ([datetime]$invitation.ResponseDate -gt [datetime]$campaign.ResponseDeadline)) -or
                  ($invitation.InvitationDate -and ([datetime]$invitation.ResponseDate -lt [datetime]$invitation.InvitationDate))) {
            Add-Issue 'Response date' $invitation.Title 'Response falls outside the recorded campaign or invitation dates.'
        }
    }
}

# 4. Training readiness for delivered teaching.
foreach ($record in ($delivery | Where-Object { $_.DeliveryStatus -eq 'Delivered' })) {
    $completed = @($training | Where-Object {
        $_.CandidateLink -and $_.CandidateLink -eq $record.CandidateLink -and
        $_.AcademicYear -eq $record.AcademicYear -and
        $_.TrainingType -eq 'Academic Staff Training' -and
        $_.TrainingStatus -eq 'Complete' -and $_.CompletionVerified -eq $true -and $_.CompletionDate
    })
    if ($completed.Count -eq 0) {
        Add-Issue 'Training readiness' $record.Title 'No verified completed academic staff training recorded for this academic year.'
    }
}

# 5. Payment checks: one payment record per delivery and correct amount.
$payments | Where-Object DeliveryLink |
    Group-Object DeliveryLink | Where-Object Count -gt 1 | ForEach-Object {
        Add-Issue 'Duplicate payment' ($_.Group.Title -join ', ') 'More than one payment linked to a delivery record.'
    }

foreach ($payment in $payments) {
    $record = $delivery | Where-Object { $_.ItemId -eq $payment.DeliveryLink } | Select-Object -First 1
    if (!$record -or $record.DeliveryVerified -ne $true -or $record.DeliveryStatus -ne 'Delivered') {
        Add-Issue 'Payment verification' $payment.Title 'Linked delivery is missing, unverified or not marked delivered.'
    }
    try {
        $hours = Read-Number $payment.PayableHours
        $rate = Read-Number $payment.HourlyRate
        $amount = Read-Number $payment.GrossAmount
        if ($record -and $hours -ne (Read-Number $record.PayableHours)) {
            Add-Issue 'Payment hours' $payment.Title 'Payable hours differ from the linked delivery.'
        }
        if ([math]::Abs(($hours * $rate) - $amount) -gt 0.005) {
            Add-Issue 'Payment calculation' $payment.Title 'Gross amount does not equal hours multiplied by hourly rate.'
        }
    } catch {
        Add-Issue 'Payment calculation' $payment.Title 'Required numeric value is missing or invalid.'
    }
}

Write-Host ""
Write-Host "Academic Operations Hub - Data Quality Check" -ForegroundColor Cyan
Write-Host "Date: $(Get-Date -Format 'dd MMM yyyy HH:mm')"
Write-Host "Registers checked: 6"
Write-Host "Records read: $($invitations.Count + $campaigns.Count + $sessions.Count + $training.Count + $delivery.Count + $payments.Count)"
Write-Host "Exceptions identified: $($issues.Count)"
Write-Host ""

if ($issues.Count -gt 0) {
    $issues | Sort-Object Check, Records | Format-Table -Wrap -AutoSize
    Write-Host "Review the findings before changing any records."
} else {
    Write-Host "No exceptions found in the selected checks."
}

if ($ExportPath) {
    $issues | Sort-Object Check, Records | Export-Csv -LiteralPath $ExportPath -NoTypeInformation -Encoding utf8
    Write-Host "Results saved to: $ExportPath"
}
