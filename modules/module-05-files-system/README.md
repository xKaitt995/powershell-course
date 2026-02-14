# Módulo 5: Sistema de Archivos y Procesos

Domina la gestión de archivos, procesos, servicios, registro de Windows y logs de eventos.

## 🎯 Objetivos

- ✅ Gestionar archivos y directorios
- ✅ Trabajar con procesos y servicios
- ✅ Manipular el registro de Windows
- ✅ Leer y filtrar event logs

## ⏱️ Tiempo: 6-7 horas

---

## 📚 Lección 1: Operaciones del Sistema de Archivos

### Navegación

```powershell
Get-Location          # Directorio actual (alias: pwd)
Set-Location C:\      # Cambiar directorio (alias: cd)
Get-ChildItem         # Listar contenido (alias: ls, dir)
```

### Operaciones con Archivos

```powershell
# Crear
New-Item -Path "file.txt" -ItemType File
New-Item -Path "folder" -ItemType Directory

# Copiar
Copy-Item "source.txt" "destination.txt"
Copy-Item "folder" "destfolder" -Recurse

# Mover
Move-Item "file.txt" "newlocation/"

# Eliminar
Remove-Item "file.txt"
Remove-Item "folder" -Recurse -Force

# Renombrar
Rename-Item "old.txt" "new.txt"
```

### Leer Archivos

```powershell
# Leer todo
Get-Content "file.txt"

# Primeras 10 líneas
Get-Content "file.txt" -TotalCount 10

# Últimas 10 líneas
Get-Content "file.txt" -Tail 10

# Monitorear cambios (like tail -f)
Get-Content "log.txt" -Wait
```

### Escribir Archivos

```powershell
# Sobrescribir
"Text" | Out-File "file.txt"

# Agregar
"More text" | Add-Content "file.txt"

# Reemplazar contenido
"New content" | Set-Content "file.txt"
```

### Verificar Existencia

```powershell
# Archivo o carpeta existe
Test-Path "file.txt"

# Es carpeta
Test-Path "folder" -PathType Container

# Es archivo
Test-Path "file.txt" -PathType Leaf
```

---

## 📚 Lección 2: Procesos y Servicios

### Procesos

```powershell
# Listar todos
Get-Process

# Proceso específico
Get-Process -Name "explorer"

# Top procesos por CPU
Get-Process | Sort-Object CPU -Descending | Select-Object -First 10

# Detener proceso
Stop-Process -Name "notepad"
Stop-Process -Id 1234

# Iniciar proceso
Start-Process "notepad.exe"
Start-Process "chrome.exe" -ArgumentList "https://google.com"
```

### Servicios

```powershell
# Listar todos
Get-Service

# Servicio específico
Get-Service -Name "wuauserv"

# Filtrar por estado
Get-Service | Where-Object {$_.Status -eq "Running"}
Get-Service | Where-Object {$_.Status -eq "Stopped"}

# Controlar servicios
Start-Service "servicename"
Stop-Service "servicename"
Restart-Service "servicename"

# Cambiar tipo de inicio
Set-Service -Name "service" -StartupType Automatic
Set-Service -Name "service" -StartupType Manual
Set-Service -Name "service" -StartupType Disabled
```

### WMI/CIM

```powershell
# Información del SO
Get-CimInstance -ClassName Win32_OperatingSystem

# Información del sistema
Get-CimInstance -ClassName Win32_ComputerSystem

# Discos
Get-CimInstance -ClassName Win32_LogicalDisk
```

---

## 📚 Lección 3: Registro y Event Logs

### Registro de Windows

```powershell
# Navegar como sistema de archivos
Set-Location HKLM:\
Get-ChildItem

# Leer valor del registro
Get-ItemProperty -Path "HKLM:\Software\Microsoft\Windows NT\CurrentVersion"

# Establecer valor
Set-ItemProperty -Path "HKCU:\Software\MyApp" -Name "Setting" -Value "Value"

# Crear clave
New-Item -Path "HKCU:\Software\MyApp"

# Crear valor
New-ItemProperty -Path "HKCU:\Software\MyApp" -Name "Version" -Value "1.0"

# Eliminar
Remove-Item "HKCU:\Software\MyApp" -Recurse
```

### Event Logs

```powershell
# Últimos 10 eventos de Application
Get-EventLog -LogName Application -Newest 10

# Errores recientes del sistema
Get-EventLog -LogName System -EntryType Error -Newest 20

# Usando Get-WinEvent (más moderno)
Get-WinEvent -LogName Application -MaxEvents 10

# Filtrar eventos
Get-WinEvent -FilterHashtable @{
    LogName = 'System'
    Level = 2  # Error
    StartTime = (Get-Date).AddDays(-1)
}

# Exportar
Get-EventLog -LogName Application | Export-Csv "events.csv"
```

---

## 💡 Ejemplos Prácticos

### Ejemplo 1: Limpieza de Archivos Temporales

```powershell
# Eliminar archivos .tmp más antiguos de 30 días
Get-ChildItem C:\Temp -Filter *.tmp -Recurse |
    Where-Object {$_.LastWriteTime -lt (Get-Date).AddDays(-30)} |
    Remove-Item -Force
```

### Ejemplo 2: Monitoreo de Servicios

```powershell
# Encontrar servicios críticos detenidos
$criticalServices = "wuauserv", "Spooler", "W3SVC"

foreach ($service in $criticalServices) {
    $svc = Get-Service -Name $service -ErrorAction SilentlyContinue
    if ($svc -and $svc.Status -ne "Running") {
        Write-Host "ALERTA: $service está $($svc.Status)" -ForegroundColor Red
        Start-Service $service
    }
}
```

### Ejemplo 3: Reporte de Espacio en Disco

```powershell
Get-CimInstance -ClassName Win32_LogicalDisk |
    Where-Object {$_.DriveType -eq 3} |
    Select-Object DeviceID,
        @{N='SizeGB';E={[math]::Round($_.Size / 1GB, 2)}},
        @{N='FreeGB';E={[math]::Round($_.FreeSpace / 1GB, 2)}},
        @{N='UsedPercent';E={[math]::Round(($_.Size - $_.FreeSpace) / $_.Size * 100, 2)}}
```

---

## 🧪 Ejercicios

1-3: Gestión de archivos
4-6: Procesos y servicios
7-9: Registro y eventos
10: Proyecto de limpieza y monitoreo

**Total:** 10 ejercicios | 4-5 horas

---

## 📝 Quiz

[📋 Realizar Quiz](quiz.md) - 10 preguntas

---

## ✅ Checklist

- [ ] Gestiono archivos y directorios
- [ ] Trabajo con procesos y servicios
- [ ] Accedo al registro de Windows
- [ ] Leo y filtro event logs
- [ ] 10 ejercicios completados
- [ ] Quiz aprobado 70%+

---

## ➡️ Siguiente

[Módulo 6: Remoting y Automatización](../module-06-remoting-automation/README.md)
