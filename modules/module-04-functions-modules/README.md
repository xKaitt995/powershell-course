# Módulo 4: Funciones y Módulos

Aprende a escribir código reutilizable y organizado creando funciones y módulos de PowerShell.

## 🎯 Objetivos

- ✅ Crear funciones básicas y avanzadas
- ✅ Usar parámetros y validación
- ✅ Crear funciones pipeline-aware
- ✅ Desarrollar y distribuir módulos

## ⏱️ Tiempo: 6-8 horas

---

## 📚 Lección 1: Creando Funciones

### Función Básica

```powershell
function Get-Greeting {
    param (
        [string]$Name
    )
    return "Hello, $Name!"
}

# Llamar la función
Get-Greeting -Name "Leandro"
# Salida: Hello, Leandro!
```

### Parámetros Avanzados

```powershell
function Connect-Server {
    param (
        # Parámetro obligatorio
        [Parameter(Mandatory=$true)]
        [string]$ServerName,
        
        # Parámetro opcional con valor predeterminado
        [Parameter(Mandatory=$false)]
        [int]$Port = 443,
        
        # Validación de conjunto
        [ValidateSet("HTTP", "HTTPS")]
        [string]$Protocol = "HTTPS"
    )
    
    Write-Host "Connecting to $Protocol://$ServerName:$Port"
}

# Uso
Connect-Server -ServerName "server01"
Connect-Server -ServerName "server01" -Port 8080 -Protocol "HTTP"
```

### Atributos de Parámetros

```powershell
function New-User {
    param (
        [Parameter(Mandatory=$true)]
        [ValidateNotNullOrEmpty()]    # No puede estar vacío
        [string]$Name,
        
        [ValidateRange(18,120)]       # Rango de valores
        [int]$Age,
        
        [ValidatePattern("^[A-Z]")]   # Debe coincidir con regex
        [string]$Code,
        
        [ValidateScript({Test-Path $_})]  # Script de validación personalizada
        [string]$Path
    )
}
```

---

## 📚 Lección 2: Funciones Avanzadas y Pipeline

### Pipeline-Aware Functions

```powershell
function Get-FileSize {
    [CmdletBinding()]
    param (
        [Parameter(ValueFromPipeline=$true)]
        [string]$Path
    )
    
    begin {
        Write-Host "Starting file size calculation..."
    }
    
    process {
        if (Test-Path $Path) {
            $size = (Get-Item $Path).Length
            [PSCustomObject]@{
                Path = $Path
                SizeKB = [math]::Round($size / 1KB, 2)
            }
        }
    }
    
    end {
        Write-Host "Calculation complete"
    }
}

# Uso con pipeline
Get-ChildItem *.txt | Get-FileSize
```

### Return Types y Output

```powershell
function Get-UserInfo {
    [OutputType([PSCustomObject])]
    param([string]$UserName)
    
    # Retornar objeto personalizado
    [PSCustomObject]@{
        Name = $UserName
        Date = Get-Date
        Status = "Active"
    }
}

# Usar el resultado
$user = Get-UserInfo -UserName "Leandro"
$user.Name
$user.Date
```

### CmdletBinding y Características Avanzadas

```powershell
function Write-Log {
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]$Message,
        
        [ValidateSet("Info","Warning","Error")]
        [string]$Level = "Info"
    )
    
    # SupportsShouldProcess permite -WhatIf y -Confirm
    if ($PSCmdlet.ShouldProcess($Message, "Write log")) {
        "$((Get-Date).ToString()) [$Level] $Message" | 
            Add-Content -Path log.txt
    }
}

# Uso
Write-Log "Sistema iniciado"
Write-Log "Error crítico" -Level Error -WhatIf
```

---

## 📚 Lección 3: Módulos y Organización de Scripts

### Crear un Módulo

**1. Crear archivo .psm1 (MyModule.psm1):**

```powershell
function Get-ServerStatus {
    param([string]$ServerName)
    
    Test-Connection -ComputerName $ServerName -Count 1 -Quiet
}

function Start-BackupJob {
    param([string]$Path)
    
    if (Test-Path $Path) {
        Compress-Archive -Path $Path -DestinationPath "backup.zip"
    }
}

# Exportar funciones públicas
Export-ModuleMember -Function Get-ServerStatus, Start-BackupJob
```

**2. Crear manifiesto .psd1:**

```powershell
New-ModuleManifest -Path MyModule.psd1 `
    -RootModule MyModule.psm1 `
    -Author "Leandro Narros" `
    -CompanyName "Tu Empresa" `
    -Description "Server management module" `
    -ModuleVersion "1.0.0"
```

**3. Importar y usar:**

```powershell
# Importar módulo
Import-Module ./MyModule.psm1

# Usar funciones
Get-ServerStatus -ServerName "Server01"
Start-BackupJob -Path "C:\Data"
```

### Ubicaciones de Módulos

```powershell
# Ver rutas donde PowerShell busca módulos
$env:PSModulePath -split ';'

# Ubicaciones comunes:
# Windows: C:\Program Files\PowerShell\Modules
#          C:\Users\Usuario\Documents\PowerShell\Modules
# Linux:   ~/.local/share/powershell/Modules
#          /usr/local/share/powershell/Modules
```

### Comandos de Módulos

```powershell
# Listar módulos disponibles
Get-Module -ListAvailable

# Importar módulo
Import-Module ModuleName

# Ver comandos de un módulo
Get-Command -Module ModuleName

# Remover módulo de sesión
Remove-Module ModuleName

# Ver módulos cargados
Get-Module
```

---

## 💡 Ejemplo Completo: Módulo de Gestión

**ServerTools.psm1:**

```powershell
function Get-ServerInfo {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipeline)]
        [string]$ComputerName
    )
    
    process {
        [PSCustomObject]@{
            Name = $ComputerName
            Online = Test-Connection $ComputerName -Count 1 -Quiet
            OS = (Get-CimInstance -ClassName Win32_OperatingSystem -ComputerName $ComputerName).Caption
            MemoryGB = [math]::Round((Get-CimInstance -ClassName Win32_ComputerSystem -ComputerName $ComputerName).TotalPhysicalMemory / 1GB, 2)
        }
    }
}

function Restart-ServerSafe {
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact='High')]
    param (
        [Parameter(Mandatory)]
        [string]$ComputerName
    )
    
    if ($PSCmdlet.ShouldProcess($ComputerName, "Restart computer")) {
        Restart-Computer -ComputerName $ComputerName -Force
    }
}

Export-ModuleMember -Function Get-ServerInfo, Restart-ServerSafe
```

**Uso:**

```powershell
Import-Module .\ServerTools.psm1

# Pipeline
"Server01", "Server02" | Get-ServerInfo

# Con confirmación
Restart-ServerSafe -ComputerName "Server01" -Confirm
```

---

## 🧪 Ejercicios

1-3: Funciones básicas
4-6: Parámetros y validación
7-9: Funciones pipeline-aware
10-12: Tu primer módulo personalizado

**Total:** 12 ejercicios | 4-5 horas

---

## 📝 Quiz

[📋 Realizar Quiz](quiz.md) - 12 preguntas

---

## ✅ Checklist

- [ ] Creo funciones básicas
- [ ] Uso par ámetros avanzados
- [ ] Implemento validación
- [ ] Creo funciones pipeline-aware
- [ ] Desarrollé mi primer módulo
- [ ] Exporto funciones correctamente
- [ ] 12 ejercicios completados
- [ ] Quiz aprobado 70%+

---

## ➡️ Siguiente

[Módulo 5: Sistema de Archivos](../module-05-files-system/README.md)
