# PKeet User Dashboard - Create local database using SQL Server LocalDB
# Run this script to create the database and apply schema (optional - API can use EF migrations instead)

$dbName = "PKeetDashboardDB"
$instance = "(localdb)\MSSQLLocalDB"
$schemaPath = Join-Path $PSScriptRoot "schemas\users.sql"

Write-Host "Creating database '$dbName' on $instance..." -ForegroundColor Cyan
sqlcmd -S $instance -Q "IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = '$dbName') CREATE DATABASE [$dbName]"
if ($LASTEXITCODE -ne 0) {
    Write-Host "Failed to create database. Ensure SQL Server LocalDB is installed." -ForegroundColor Red
    exit 1
}

Write-Host "Applying schema..." -ForegroundColor Cyan
sqlcmd -S $instance -d $dbName -i $schemaPath
if ($LASTEXITCODE -ne 0) {
    Write-Host "Schema apply failed." -ForegroundColor Red
    exit 1
}

Write-Host "Database setup complete. Connection string:" -ForegroundColor Green
Write-Host "Server=$instance;Database=$dbName;Integrated Security=true;TrustServerCertificate=true;" -ForegroundColor Yellow
