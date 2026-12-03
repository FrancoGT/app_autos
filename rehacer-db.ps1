# Recrea la base de desarrollo de este proyecto. BORRA sus datos actuales.
# Ejecutar desde PowerShell: .\rehacer-db.ps1
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
Push-Location -LiteralPath $PSScriptRoot
try {
    if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot 'esquema_db.sql'))) {
        throw 'No se encuentra esquema_db.sql. No se ha modificado la base.'
    }

    # Comprobar Docker y Compose antes de detener servicios o borrar el volumen.
    & docker compose config --quiet
    if ($LASTEXITCODE -ne 0) { throw 'La configuracion de Docker Compose no es valida.' }
    & docker info --format '{{.ServerVersion}}'
    if ($LASTEXITCODE -ne 0) { throw 'No se puede acceder a Docker. Inicia Docker Desktop y vuelve a ejecutar el script.' }

    Write-Warning 'Se borraran todos los datos de la base Docker de este proyecto y se importara esquema_db.sql.'
    & docker compose down --volumes
    if ($LASTEXITCODE -ne 0) { throw 'No se pudo eliminar el volumen anterior.' }

    # MySQL importa el esquema montado al crear el volumen nuevo.
    & docker compose up -d --build --wait --wait-timeout 240
    if ($LASTEXITCODE -ne 0) {
        & docker compose logs --tail 80 db app
        throw 'La reconstruccion fallo. Revisa los errores anteriores.'
    }

    # Verificar la cuenta inicial (clave MD5 heredada de CI3; se convierte a password_hash al primer login).
    $verify = @'
$db = new mysqli(getenv('database_default_hostname'), getenv('database_default_username'), getenv('database_default_password'), getenv('database_default_database'));
$user = $db->query("SELECT password, estado_usuario FROM users WHERE username='admin'")->fetch_assoc();
$vehiculos = (int) $db->query("SELECT COUNT(*) AS n FROM vehiculos WHERE status=1")->fetch_assoc()['n'];
$ok = $user && $user['estado_usuario'] == 1 && (hash_equals($user['password'], md5('admin')) || password_verify('admin', $user['password']));
if (!$ok) { fwrite(STDERR, "ERROR: la cuenta admin no es valida.\n"); exit(1); }
echo "OK: usuario admin activo con clave admin; $vehiculos vehiculos activos.\n";
'@
    $verify | & docker compose exec -T app php -r 'eval(stream_get_contents(STDIN));'
    if ($LASTEXITCODE -ne 0) { throw 'No se pudo verificar la cuenta inicial.' }

    Write-Host 'Base reconstruida. Entra en /login con usuario admin y clave admin.' -ForegroundColor Green
    & docker compose port app 80
} finally {
    Pop-Location
}
