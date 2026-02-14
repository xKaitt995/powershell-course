<#
.SYNOPSIS
    Script de Verificación de Instalación de PowerShell

.DESCRIPTION
    Este script verifica que PowerShell esté correctamente instalado
    y configurado para el curso. Comprueba la versión, módulos básicos,
    y configuración del entorno.

.AUTHOR
    Leandro Narros - PowerShell Complete Course

.VERSION
    1.0.0
#>

# Colores para output
$script:SuccessColor = "Green"
$script:ErrorColor = "Red"
$script:WarningColor = "Yellow"
$script:InfoColor = "Cyan"

# ==============================================================================
# BANNER
# ==============================================================================

Write-Host @"

╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║     PowerShell Complete Course                            ║
║     Verificación de Instalación                           ║
║                                                           ║
╚═══════════════════════════════════════════════════════════╝

"@ -ForegroundColor $InfoColor

# ==============================================================================
# FUNCIONES
# ==============================================================================

function Test-PowerShellVersion {
    Write-Host "`n[1/5] Verificando versión de PowerShell..." -ForegroundColor $InfoColor
    
    $version = $PSVersionTable.PSVersion
    $edition = $PSVersionTable.PSEdition
    
    Write-Host "  Versión: $version" -ForegroundColor White
    Write-Host "  Edición: $edition" -ForegroundColor White
    
    if ($version.Major -ge 7) {
        Write-Host "  ✓ PowerShell 7+ detectado - Excelente!" -ForegroundColor $SuccessColor
        return $true
    }
    elseif ($version.Major -eq 5 -and $version.Minor -eq 1) {
        Write-Host "  ⚠ Windows PowerShell 5.1 - Funcional pero recomendamos PowerShell 7+" -ForegroundColor $WarningColor
        return $true
    }
    else {
        Write-Host "  ✗ Versión antigua detectada - Por favor actualiza" -ForegroundColor $ErrorColor
        return $false
    }
}

function Test-ExecutionPolicy {
    Write-Host "`n[2/5] Verificando Execution Policy..." -ForegroundColor $InfoColor
    
    $policy = Get-ExecutionPolicy
    Write-Host "  Política actual: $policy" -ForegroundColor White
    
    if ($policy -in @('Unrestricted', 'RemoteSigned', 'Bypass')) {
        Write-Host "  ✓ Execution Policy permite ejecutar scripts" -ForegroundColor $SuccessColor
        return $true
    }
    else {
        Write-Host "  ✗ Execution Policy muy restrictiva" -ForegroundColor $ErrorColor
        Write-Host "  Ejecuta: Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser" -ForegroundColor $WarningColor
        return $false
    }
}

function Test-CoreModules {
    Write-Host "`n[3/5] Verificando módulos esenciales..." -ForegroundColor $InfoColor
    
    $requiredModules = @('Microsoft.PowerShell.Management', 'Microsoft.PowerShell.Utility')
    $allPresent = $true
    
    foreach ($module in $requiredModules) {
        if (Get-Module -ListAvailable -Name $module) {
            Write-Host "  ✓ $module" -ForegroundColor $SuccessColor
        }
        else {
            Write-Host "  ✗ $module - No encontrado" -ForegroundColor $ErrorColor
            $allPresent = $false
        }
    }
    
    return $allPresent
}

function Test-Environment {
    Write-Host "`n[4/5] Verificando entorno..." -ForegroundColor $InfoColor
    
    # Sistema operativo
    $os = if ($IsWindows -or $PSVersionTable.PSVersion.Major -le 5) {
        "Windows"
    }
    elseif ($IsMacOS) {
        "macOS"
    }
    elseif ($IsLinux) {
        "Linux"
    }
    else {
        "Desconocido"
    }
    
    Write-Host "  Sistema operativo: $os" -ForegroundColor White
    Write-Host "  Directorio actual: $PWD" -ForegroundColor White
    Write-Host "  Home: $HOME" -ForegroundColor White
    
    Write-Host "  ✓ Entorno detectado correctamente" -ForegroundColor $SuccessColor
    return $true
}

function Test-BasicCommands {
    Write-Host "`n[5/5] Probando comandos básicos..." -ForegroundColor $InfoColor
    
    try {
        # Test Get-Command
        $null = Get-Command Get-Process -ErrorAction Stop
        Write-Host "  ✓ Get-Command funciona" -ForegroundColor $SuccessColor
        
        # Test Get-Help
        $null = Get-Help Get-Process -ErrorAction Stop
        Write-Host "  ✓ Get-Help funciona" -ForegroundColor $SuccessColor
        
        # Test Pipeline
        $null = Get-Process | Select-Object -First 1
        Write-Host "  ✓ Pipeline funciona" -ForegroundColor $SuccessColor
        
        return $true
    }
    catch {
        Write-Host "  ✗ Error probando comandos básicos" -ForegroundColor $ErrorColor
        return $false
    }
}

function Show-Summary {
    param([bool[]]$results)
    
    Write-Host "`n╔═══════════════════════════════════════════════════════════╗" -ForegroundColor $InfoColor
    Write-Host "║              RESUMEN DE VERIFICACIÓN                     ║" -ForegroundColor $InfoColor
    Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor $InfoColor
    
    $passed = ($results | Where-Object {$_}).Count
    $total = $results.Count
    
    Write-Host "`n  Pruebas pasadas: $passed/$total" -ForegroundColor White
    
    if ($passed -eq $total) {
        Write-Host "`n  ✓ ¡TODO LISTO!" -ForegroundColor $SuccessColor
        Write-Host "  Tu instalación de PowerShell está correctamente configurada." -ForegroundColor White
        Write-Host "  Puedes comenzar con el Módulo 1 del curso." -ForegroundColor White
        Write-Host "`n  Siguiente paso: modules/module-01-introduction/README.md" -ForegroundColor $InfoColor
    }
    elseif ($passed -ge $total - 1) {
        Write-Host "`n  ⚠ CASI LISTO" -ForegroundColor $WarningColor
        Write-Host "  Hay advertencias menores, pero puedes comenzar el curso." -ForegroundColor White
        Write-Host "  Considera resolver las advertencias para una mejor experiencia." -ForegroundColor White
    }
    else {
        Write-Host "`n  ✗ ATENCIÓN REQUERIDA" -ForegroundColor $ErrorColor
        Write-Host "  Algunas pruebas fallaron. Por favor revisa los errores arriba." -ForegroundColor White
        Write-Host "  Consulta la guía de instalación apropiada en docs/setup/" -ForegroundColor White
    }
}

function Show-SystemInfo {
    Write-Host "`n╔═══════════════════════════════════════════════════════════╗" -ForegroundColor $InfoColor
    Write-Host "║              INFORMACIÓN DEL SISTEMA                      ║" -ForegroundColor $InfoColor
    Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor $InfoColor
    
    $PSVersionTable | Format-Table -AutoSize
}

# ==============================================================================
# MAIN
# ==============================================================================

try {
    # Ejecutar todas las pruebas
    $results = @(
        (Test-PowerShellVersion),
        (Test-ExecutionPolicy),
        (Test-CoreModules),
        (Test-Environment),
        (Test-BasicCommands)
    )
    
    # Mostrar resumen
    Show-Summary -results $results
    
    # Mostrar información del sistema
    Show-SystemInfo
    
    Write-Host "`n" -NoNewline
}
catch {
    Write-Host "`n✗ Error durante la verificación: $_" -ForegroundColor $ErrorColor
    exit 1
}
