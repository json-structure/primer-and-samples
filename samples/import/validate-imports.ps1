# Test JSON Structure Import Extension Examples using the json-structure SDK
# Run ..\install-validators.ps1 first to install the validators
Write-Host "Testing JSON Structure Import Extension Examples" -ForegroundColor Yellow
Write-Host "=" * 60

# Test library schemas first 
Write-Host "`nTesting Library Schemas:" -ForegroundColor Cyan
$libraries = @(
    "02-namespace-import\person-library\schema.struct.json",
    "02-namespace-import\financial-library\schema.struct.json"
)

foreach ($lib in $libraries) {
    $result = python -m json_structure.schema_validator --extended --allowimport (Join-Path $PSScriptRoot $lib) 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ $lib" -ForegroundColor Green
    } else {
        throw "Library validation failed for ${lib}: $result"
    }
}

# Test import example schemas
Write-Host "`nTesting Import Example Schemas:" -ForegroundColor Cyan
$importSchemas = @(
    "01-root-import\schema.struct.json",
    "02-namespace-import\schema.struct.json", 
    "03-importdefs-only\schema.struct.json",
    "04-shadowing\schema.struct.json"
)

$importMap = @(
    '--importmap', "https://schemas.example.com/common/person=$(Join-Path $PSScriptRoot '02-namespace-import/person-library/schema.struct.json')"
    '--importmap', "https://schemas.example.com/common/financial=$(Join-Path $PSScriptRoot '02-namespace-import/financial-library/schema.struct.json')"
)
foreach ($schema in $importSchemas) {
    $result = python -m json_structure.schema_validator --extended --allowimport @importMap (Join-Path $PSScriptRoot $schema) 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ $schema" -ForegroundColor Green
    } else {
        throw "Schema validation failed for ${schema}: $result"
    }
}

# Test example instances
Write-Host "`nTesting Example Instances:" -ForegroundColor Cyan
$instances = @(
    @("01-root-import\example.json", "01-root-import\schema.struct.json"),
    @("02-namespace-import\example.json", "02-namespace-import\schema.struct.json"),
    @("03-importdefs-only\example.json", "03-importdefs-only\schema.struct.json"),
    @("04-shadowing\example.json", "04-shadowing\schema.struct.json")
)

foreach ($test in $instances) {
    $instance = $test[0]
    $schema = $test[1]
    $result = python -m json_structure.instance_validator --extended --allowimport @importMap (Join-Path $PSScriptRoot $instance) (Join-Path $PSScriptRoot $schema) 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ $instance" -ForegroundColor Green
    } else {
        throw "Instance validation failed for ${instance}: $result"
    }
}

Write-Host "`nImport Extension Validation Complete!" -ForegroundColor Yellow