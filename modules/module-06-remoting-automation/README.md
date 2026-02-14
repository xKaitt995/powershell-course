# Módulo 6: Remoting y Automatización

El módulo final donde aprenderás a gestionar sistemas remotos, manejar errores profesionalmente, y automatizar tareas complejas.

## 🎯 Objetivos

- ✅ PowerShell Remoting (WinRM/SSH)
- ✅ Manejo avanzado de errores
- ✅ Scheduled Tasks y Jobs
- ✅ Workflows y automatización empresarial

## ⏱️ Tiempo: 8-10 horas

---

## 📚 Lección 1: PowerShell Remoting

### Habilitar Remoting

```powershell
# Ejecutar en máquinas remotas
Enable-PSRemoting -Force

# Agregar a TrustedHosts (si no están en dominio)
Set-Item WSMan:\localhost\Client\TrustedHosts -Value "Server01,Server02"
```

### One-to-One Remoting (Sesión Interactiva)

```powershell
# Entrar a sesión remota
Enter-PSSession -ComputerName Server01

# Ejecutar comandos en la máquina remota
Get-Process
Get-Service

# Salir
Exit-PSSession
```

### One-to-Many Remoting (Comandos en Múltiples Servidores)

```powershell
# Ejecutar en múltiples servidores
Invoke-Command -ComputerName Server01, Server02 -ScriptBlock {
    Get-Service -Name "W3SVC"
}

# Guardar resultados
$results = Invoke-Command -ComputerName Server01, Server02 -ScriptBlock {
    Get-Process | Sort-Object CPU -Descending | Select-Object -First 5
}
```

### Con Credenciales

```powershell
# Solicitar credenciales
$cred = Get-Credential

# Usar credenciales
Invoke-Command -ComputerName Server01 -Credential $cred -ScriptBlock {
    Get-Process
}
```

### Sesiones Persistentes

```powershell
# Crear sesión
$session = New-PSSession -ComputerName Server01

# Usar sesión múltiples veces
Invoke-Command -Session $session -ScriptBlock {
    $env:COMPUTERNAME
}

Invoke-Command -Session $session -ScriptBlock {
    Get-Service
}

# Cerrar sesión
Remove-PSSession $session
```

### Copiar Archivos

```powershell
# Crear sesión
$session = New-PSSession -ComputerName Server01

# Copiar a remoto
Copy-Item -Path "local.txt" -Destination "C:\Temp" -ToSession $session

# Copiar desde remoto
Copy-Item -Path "C:\Temp\remote.txt" -Destination "." -FromSession $session

# Cerrar
Remove-PSSession $session
```

---

## 📚 Lección 2: Manejo de Errores

### Try-Catch-Finally

```powershell
try {
    # Código que puede fallar
    Get-Item "nonexistent.txt" -ErrorAction Stop
    Write-Host "File found"
}
catch {
    # Manejar error
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}
finally {
    # Siempre se ejecuta (limpieza)
    Write-Host "Cleanup operations"
}
```

### Error Action Preference

```powershell
# A nivel de sesión
$ErrorActionPreference = "Stop"           # Detiene en error
$ErrorActionPreference = "Continue"       # Continúa (default)
$ErrorActionPreference = "SilentlyContinue"  # Suprime errores

# A nivel de cmdlet
Get-Item "file.txt" -ErrorAction SilentlyContinue
```

### Errores Personalizados

```powershell
# Lanzar error (terminating)
throw "Custom error message"

# Error no-terminating
Write-Error "Non-terminating error"

# Guardar en variable
Get-Item "file.txt" -ErrorVariable myError -ErrorAction SilentlyContinue
$myError
```

### Validación

```powershell
function Process-File {
    param($path)
    
    if (-not (Test-Path $path)) {
        throw "Path not found: $path"
    }
    
    try {
        $content = Get-Content $path
        # Procesar...
    }
    catch {
        Write-Error "Failed to process $path : $_"
        return
    }
}
```

---

## 📚 Lección 3: Scheduled Tasks y Automatización

### Scheduled Tasks

```powershell
# Crear acción
$action = New-ScheduledTaskAction `
    -Execute "PowerShell.exe" `
    -Argument "-File C:\Scripts\backup.ps1"

# Crear trigger (diario a las 2 AM)
$trigger = New-ScheduledTaskTrigger -Daily -At 2am

# Registrar tarea
Register-ScheduledTask `
    -TaskName "DailyBackup" `
    -Action $action `
    -Trigger $trigger `
    -Description "Daily backup script"

# Gestionar tareas
Get-ScheduledTask -TaskName "DailyBackup"
Start-ScheduledTask -TaskName "DailyBackup"
Disable-ScheduledTask -TaskName "DailyBackup"
Unregister-ScheduledTask -TaskName "DailyBackup"
```

### Background Jobs

```powershell
# Iniciar job
$job = Start-Job -ScriptBlock {
    # Tarea larga
    Start-Sleep -Seconds 30
    Get-Process
}

# Ver jobs
Get-Job

# Ver estado
$job | Get-Job

# Obtener resultados
Receive-Job -Id $job.Id

# Limpiar
Remove-Job -Id $job.Id
```

### Jobs con Parámetros

```powershell
$job = Start-Job -ScriptBlock {
    param($ServerName)
    Get-Service -ComputerName $ServerName
} -ArgumentList "Server01"

# Esperar completado
Wait-Job -Id $job.Id

# Resultados
Receive-Job -Id $job.Id -Keep  # -Keep para no borrar resultados
```

---

## 💡 Ejemplos Completos

### Ejemplo 1: Deploy en Múltiples Servidores

```powershell
$servers = "Server01", "Server02", "Server03"

$results = Invoke-Command -ComputerName $servers -ScriptBlock {
    # Detener servicio
    Stop-Service "MyApp"
    
    # Copiar nueva versión
    Copy-Item "\\share\newversion\*" "C:\App\" -Force -Recurse
    
    # Iniciar servicio
    Start-Service "MyApp"
    
    # Verificar
    Get-Service "MyApp"
}

$results | Format-Table PSComputerName, Status
```

### Ejemplo 2: Script Robusto con Error Handling

```powershell
function Backup-Data {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Source,
        
        [Parameter(Mandatory)]
        [string]$Destination
    )
    
    try {
        # Validar source
        if (-not (Test-Path $Source)) {
            throw "Source path not found: $Source"
        }
        
        # Crear destination si no existe
        if (-not (Test-Path $Destination)) {
            New-Item -Path $Destination -ItemType Directory -Force | Out-Null
        }
        
        # Backup
        $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
        $destination = Join-Path $Destination "backup_$timestamp.zip"
        
        Compress-Archive -Path $Source -DestinationPath $destination
        
        Write-Host "Backup completed: $destination" -ForegroundColor Green
        return $destination
    }
    catch {
        Write-Error "Backup failed: $_"
        throw
    }
}
```

### Ejemplo 3: Automatización Completa

```powershell
# Script: DailyMaintenance.ps1

param(
    [string[]]$Servers = @("Server01", "Server02")
)

$ErrorActionPreference = "Stop"

try {
    $results = Invoke-Command -ComputerName $Servers -ScriptBlock {
        # Limpiar archivos temporales
        Get-ChildItem C:\Temp -Filter *.tmp | 
            Where-Object {$_.LastWriteTime -lt (Get-Date).AddDays(-7)} |
            Remove-Item -Force
        
        # Verificar servicios
        $services = "wuauserv", "Spooler"
        foreach ($svc in $services) {
            $service = Get-Service $svc
            if ($service.Status -ne "Running") {
                Start-Service $svc
            }
        }
        
        # Espacio en disco
        Get-PSDrive C | Select-Object Used, Free
    }
    
    # Reportar
    $results | Export-Csv "maintenance_report.csv" -NoTypeInformation
    
    Write-Host "Maintenance completed successfully" -ForegroundColor Green
}
catch {
    Write-Error "Maintenance failed: $_"
    # Enviar alerta
}
```

---

## 🧪 Ejercicios

1-3: PowerShell Remoting básico
4-6: Manejo de errores
7-8: Scheduled tasks
9-10: Proyectos de automatización enterprise

**Total:** 10 ejercicios | 5-6 horas

---

## 📝 Evaluación Final

[📋 Examen Final del Curso](../../assessments/final-exam.md) - 30 preguntas

Cubre todos los módulos (1-6). 80% mínimo para aprobar.

---

## ✅ Checklist

- [ ] Configuro y uso PowerShell Remoting
- [ ] Manejo errores profesionalmente
- [ ] Creo scheduled tasks
- [ ] Trabajo con background jobs
- [ ] 10 ejercicios completados
- [ ] Examen final aprobado 80%+

---

## 🎓 ¡Felicidades!

Has completado los 6 módulos básicos de PowerShell. Ahora puedes:

1. **Continuar con Contenido Avanzado:**
   - [Active Directory](../../advanced/active-directory)
   - [Exchange Server](../../advanced/exchange-server)
   - [SQL Server](../../advanced/sql-server)
   - [Azure Automation](../../advanced/azure-automation)

2. **Desarrollar Proyectos:**
   - [Ver todos los proyectos](../../projects/)

3. **Obtener Certificación:**
   - Completa todos los proyectos
   - Aprueba todos los quizzes
   - Aprueba el examen final

---

## 📚 Recursos

- [About Remote](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_remote)
- [About Try Catch](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_try_catch_finally)
- [About Jobs](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_jobs)
