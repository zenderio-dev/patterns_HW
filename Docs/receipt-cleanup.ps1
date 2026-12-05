param(
    [Parameter(Mandatory = $true)][string]$RecipeCode,
    [Parameter(Mandatory = $true)][string]$NomenclatureCode,
    [string]$BaseUrl = "http://127.0.0.1:8080"
)

$recipes = "$BaseUrl/api/entities/receipt"
$recipe = "$recipes/$RecipeCode"
$ingredient = "$BaseUrl/api/entities/nomenclature/$NomenclatureCode"

Write-Output "Before deletion:"
curl.exe -fsS "$recipes"
if ($LASTEXITCODE) { exit $LASTEXITCODE }
curl.exe -fsS "$recipe"
if ($LASTEXITCODE) { exit $LASTEXITCODE }

curl.exe -fsS -X DELETE -w "HTTP %{http_code}\n" "$ingredient"
if ($LASTEXITCODE) { exit $LASTEXITCODE }

Write-Output "After deletion:"
curl.exe -fsS "$recipes"
if ($LASTEXITCODE) { exit $LASTEXITCODE }
curl.exe -fsS "$recipe"
exit $LASTEXITCODE
