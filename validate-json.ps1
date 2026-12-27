
$ErrorActionPreference = "Stop"

# Read and parse the original policy
$policyObject = Get-Content ".\trust-policy.json" -Raw | ConvertFrom-Json

# Convert it into compact JSON
$cleanPolicy = $policyObject | ConvertTo-Json -Depth 20 -Compress

# Save as UTF-8 without BOM
[System.IO.File]::WriteAllText(
    (Join-Path (Get-Location) "trust-policy-clean.json"),
    $cleanPolicy,
    [System.Text.UTF8Encoding]::new($false)
)

# Validate the clean file
$check = Get-Content ".\trust-policy-clean.json" -Raw | ConvertFrom-Json
Write-Host "Clean JSON generated and validated."

# Display the exact policy being submitted
Write-Host $cleanPolicy

# Update IAM trust relationship
aws iam update-assume-role-policy `
    --role-name GitHubActionsECRRole `
    --policy-document file://trust-policy-clean.json
