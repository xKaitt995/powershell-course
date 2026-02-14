# Lección 1: ¿Qué es PowerShell?

## 📖 Introducción

PowerShell es mucho más que un simple terminal o shell de comandos. Es un framework completo de automatización y gestión de configuración desarrollado por Microsoft que ha revolucionado la forma de administrar sistemas Windows, y que ahora también está disponible en Linux y macOS.

## 🎯 Objetivos de esta Lección

- Comprender qué es PowerShell y su propósito
- Conocer las diferencias con otros shells
- Identificar casos de uso reales
- Entender su arquitectura basada en objetos

---

## ¿Qué es PowerShell?

Power Shell es un **framework de automatización y configuración** que incluye:

1. **Shell de línea de comandos** - Interfaz interactiva para ejecutar comandos
2. **Lenguaje de scripting** - Lenguaje completo de programación
3. **Runtime basado en .NET** - Aprovecha toda la potencia del framework .NET

### Definición Oficial

> "PowerShell es un shell de línea de comandos multiplataforma y lenguaje de scripting orientado a objetos, creado sobre .NET."
> — Microsoft

---

## 🚀 Características Clave

### 1. Cross-Platform (Multiplataforma)

PowerShell 7+ funciona en:
- ✅ Windows 10/11 y Server
- ✅ macOS
- ✅ Linux (Ubuntu, Debian, CentOS, etc.)

### 2. Pipeline Orientado a Objetos

A diferencia de shells tradicionales que pasan texto:

```bash
# Bash (pasa texto)
ps aux | grep python

# PowerShell (pasa objetos)
Get-Process | Where-Object {$_.Name -like "*python*"}
```

PowerShell pasa **objetos .NET completos**, no solo texto. Esto significa que puedes acceder directamente a propiedades y métodos.

### 3. Basado en .NET

PowerShell se ejecuta sobre .NET Core, lo que le da acceso a:
- Miles de clases y APIs
- Bibliotecas de terceros
- Toda la potencia del ecosistema .NET

### 4. Extensible a través de Módulos

```powershell
# Instalar módulo desde PowerShell Gallery
Install-Module -Name Az  # Azure PowerShell
Install-Module -Name ImportExcel  # Manipular Excel sin Excel
```

---

##  PowerShell vs Otros Shells

### PowerShell vs CMD (Command Prompt)

| Característica | CMD | PowerShell |
|---|---|---|
| Arquitectura | Procesa texto | Procesa objetos |
| Sintaxis | Comandos DOS | Cmdlets (Verb-Noun) |
| Scripting | Batch files (.bat) | Scripts (.ps1) |
| Funcionalidad | Limitada | Extensa |
| Multiplataforma | ❌ Solo Windows | ✅ Windows/Linux/macOS |

**Ejemplo comparativo:**

```cmd
REM CMD - obtener procesos con uso alto de CPU (difícil)
tasklist

REM PowerShell - fácil y poderoso
Get-Process | Where-Object CPU -gt 100 | Sort-Object CPU -Descending
```

### PowerShell vs Bash

| Característica | Bash | PowerShell |
|---|---|---|
| Objetos | Texto/strings | Objetos .NET |
| Filosofía | Unix: hacer una cosa bien | Windows: integración completa |
| Curva de aprendizaje | Menor (sintaxis simple) | Mayor (más conceptos) |
| Ecosistema | GNU/Linux tools | .NET + Módulos |

**Ejemplo comparativo:**

```bash
# Bash - listar archivos grandes
find . -type f -size +1M

# PowerShell - más detallado y filtrable
Get-ChildItem -Recurse | Where-Object {$_.Length -gt 1MB} | 
  Select-Object Name, Length, LastWriteTime
```

### PowerShell vs Python

Aunque PowerShell puede hacer scripting avanzado, se diferencia de Python:

| Aspecto | Python | PowerShell |
|---|---|---|
| Propósito principal | Programación general | Automatización de sistemas |
| Administración de sistemas | Bibliotecas adicionales | Integración nativa |
| Curva de aprendizaje | Moderada | Moderada-Alta |
| Remoting | Libraries (ssh, paramiko) | Remoting integrado |

---

## 💼 ¿Por Qué Aprender PowerShell?

### 1. Automatización de Tareas Repetitivas

```powershell
# Automatizar creación de 100 usuarios
1..100 | ForEach-Object {
    New-ADUser -Name "User$_" -SamAccountName "user$_"
}
```

### 2. Gestión de Infraestructura Windows

- Active Directory
- Exchange Server
- System Center
- Windows Server

### 3. DevOps y CI/CD

```powershell
# Deployment automation
$servers = "Server01", "Server02", "Server03"
$servers | ForEach-Object {
    Invoke-Command -ComputerName $_ -ScriptBlock {
        Stop-Service "MyApp"
        Copy-Item "\\share\newversion\*" "C:\App"
        Start-Service "MyApp"
    }
}
```

### 4. Cloud Management (Azure, AWS)

```powershell
# Azure VM Management
Get-AzVM | Where-Object {$_.Tags.Environment -eq "Dev"} | Stop-AzVM
```

### 5. Administración a Escala

PowerShell permite gestionar miles de servidores desde un único script.

---

## 🏗️ Arquitectura de PowerShell

### Componentes Principales

```mermaid
graph TD
    A[Usuario] --> B[PowerShell Console/ISE/VS Code]
    B --> C[PowerShell Engine]
    C --> D[.NET Runtime]
    C --> E[Cmdlets]
    C --> F[Módulos]
    E --> G[Windows/Linux/macOS]
    F --> G
```

### Cmdlets

Los cmdlets (command-lets) son comandos compilados en .NET que siguen el patrón **Verb-Noun**:

```powershell
Get-Process      # Verbo: Get, Sustantivo: Process
Stop-Service     # Verbo: Stop, Sustantivo: Service
New-Item         # Verbo: New, Sustantivo: Item
```

**Verbos aprobados:**
- `Get` - Obtener información
- `Set` - Establecer configuración
- `New` - Crear nuevo
- `Remove` - Eliminar
- `Start`/`Stop` - Iniciar/Detener
- Y muchos más...

---

## 📊 Casos de Uso Reales

### 1. Administrador de Sistemas

```powershell
# Obtener servicios detenidos en múltiples servidores
$servers = Get-Content servers.txt
$servers | ForEach-Object {
    Get-Service -ComputerName $_ | 
    Where-Object {$_.Status -eq "Stopped"} |
    Export-Csv "stopped-services.csv" -Append
}
```

### 2. Seguridad y Compliance

```powershell
# Auditar usuarios con permisos de administrador
Get-ADGroupMember "Domain Admins" | 
  Select-Object Name, SamAccountName |
  Export-Csv "admins-audit.csv"
```

### 3. Desarrollador

```powershell
# Automatizar build y deploy
git pull origin main
dotnet build -c Release
dotnet test
dotnet publish -o ./publish
```

### 4. Análisis de Data

```powershell
# Importar y analizar CSV
Import-Csv sales.csv | 
  Group-Object Region |
  ForEach-Object {
      [PSCustomObject]@{
          Region = $_.Name
          TotalSales = ($_.Group | Measure-Object Sales -Sum).Sum
      }
  }
```

---

## 📚 Historia de PowerShell

- **2006** - PowerShell 1.0 (Windows only)
- **2009** - PowerShell 2.0 (Remoting, background jobs)
- **2012** - PowerShell 3.0 (Workflows)
- **2013** - PowerShell 4.0 (Desired State Configuration)
- **2016** - PowerShell 5.1 (última versión de Windows PowerShell)
- **2018** - PowerShell Core 6.0 (cross-platform, open source)
- **2020** - PowerShell 7.0 (LTS, unifica Windows y Core)
- **2024** - PowerShell 7.4 (versión actual)

---

## 🔑 Conceptos Clave

### Windows PowerShell vs PowerShell Core/7+

| Windows PowerShell 5.1 | PowerShell 7+ |
|---|---|
| Solo Windows | Windows/Linux/macOS |
| .NET Framework | .NET Core/.NET |
| No recibe actualizaciones | Actualizaciones continuas |
| Instalado por defecto | - Requiere instalación |

**Recomendación:** Usa PowerShell 7+ para nuevos proyectos.

---

## ✅ Resumen

En esta lección aprendiste:

- ✅ PowerShell es un framework de automatización multiplataforma
- ✅ Procesa objetos .NET, no solo texto
- ✅ Sigue el patrón Verb-Noun para cmdlets
- ✅ Es extensible a través de módulos
- ✅ Ideal para automatización, cloud, DevOps y administración de sistemas
- ✅ PowerShell 7+ es la versión moderna y recomendada

---

## 🎯 Autoevaluación

Responde estas preguntas antes de continuar:

1. ¿Cuál es la principal diferencia entre PowerShell y Bash?
2. ¿Qué es un cmdlet?
3. Menciona 3 casos de uso de PowerShell
4. ¿Por qué PowerShell es más poderoso que CMD?
5. ¿Cuál es la diferencia entre Windows PowerShell 5.1 y PowerShell 7?

<details>
<summary>Ver respuestas</summary>

1. PowerShell pasa objetos por el pipeline, Bash pasa texto
2. Un cmdlet es un comando compilado que sigue el patrón Verb-Noun
3. Automatización de tareas, gestión de Active Directory, administración de Azure, DevOps CI/CD
4. PowerShell es orientado a objetos, tiene un lenguaje de scripting completo y acceso a .NET
5. PowerShell 7 es cross-platform, basado en .NET Core, y recibe actualizaciones continuas

</details>

---

## ➡️ Siguiente Lección

Ahora que entiendes qué es PowerShell, es hora de instalarlo y configurarlo.

**Continúa con:** [Lección 2: Instalación y Configuración](02-installation-setup.md)

---

## 📖 Lectura Adicional

- [About PowerShell - Microsoft Docs](https://docs.microsoft.com/powershell/scripting/overview)
- [PowerShell GitHub Repository](https://github.com/PowerShell/PowerShell)
- [PowerShell 101 for Beginners](https://learn.microsoft.com/training/paths/powershell/)
