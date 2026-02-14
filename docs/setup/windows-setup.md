# Setup Guide - Windows

Esta guía te ayudará a instalar y configurar PowerShell en Windows.

## Versiones de PowerShell

### Windows PowerShell (Preinstalado)

Windows 10 y 11 vienen con **Windows PowerShell 5.1** preinstalado, pero esta versión:
- ❌ Solo funciona en Windows
- ❌ No recibe actualizaciones nuevas
- ❌ Tiene funcionalidades limitadas

### PowerShell 7+ (Recomendado)

**PowerShell 7+** es la versión moderna y recomendada:
- ✅ Cross-platform (Windows, Linux, macOS)
- ✅ Open Source
- ✅ Actualizaciones frecuentes
- ✅ Nuevas características

## Instalación de PowerShell 7+

### Opción 1: Microsoft Store (Más Fácil)

1. Abre **Microsoft Store**
2. Busca "**PowerShell**"
3. Haz clic en **Obtener** / **Instalar**
4. Se instalará automáticamente

### Opción 2: winget (Windows 10 1709+)

```powershell
# Abrir Windows PowerShell o CMD como administrador
winget install Microsoft.PowerShell
```

### Opción 3: Instalador MSI

1. Visita: https://github.com/PowerShell/PowerShell/releases
2. Descarga el archivo `.msi` más reciente (ej: `PowerShell-7.4.1-win-x64.msi`)
3. Ejecuta el instalador
4. Sigue las instrucciones del asistente

### Opción 4: Script Automatizado

```powershell
# Ejecutar en Windows PowerShell como administrador
iex "& { $(irm https://aka.ms/install-powershell.ps1) } -UseMSI"
```

## Verificar Instalación

### Comprobar que PowerShell está Instalado

Abre PowerShell y ejecuta:

```powershell
$PSVersionTable
```

Deberías ver algo como:

```
Name                           Value
----                           -----
PSVersion                      7.4.1
PSEdition                      Core
GitCommitId                    7.4.1
OS                             Microsoft Windows 10.0.22631
Platform                       Win32NT
PSCompatibleVersions           {1.0, 2.0, 3.0, 4.0…}
PSRemotingProtocolVersion      2.3
SerializationVersion           1.1.0.1
WSManStackVersion              3.0
```

### Verificar la Versión

```powershell
pwsh --version
# Salida: PowerShell 7.4.1
```

## Configuración del Entorno

### Establecer PowerShell 7 como Predeterminado

#### En Windows Terminal

1. Abre **Windows Terminal**
2. Ve a **Configuración** (Ctrl+,)
3. En **Perfil predeterminado**, selecciona **PowerShell**
4. Guarda los cambios

#### En Visual Studio Code

1. Abre VS Code
2. Presiona `Ctrl+Shift+P`
3. Escribe: `Terminal: Select Default Profile`
4. Selecciona **PowerShell**

### Instalar Windows Terminal (Recomendado)

Windows Terminal ofrece una mejor experiencia:

```powershell
winget install Microsoft.WindowsTerminal
```

O descárgalo desde Microsoft Store.

## Configurar Visual Studio Code

### Instalar VS Code

```powershell
winget install Microsoft.VisualStudioCode
```

### Instalar Extensión de PowerShell

1. Abre VS Code
2. Ve a **Extensiones** (Ctrl+Shift+X)
3. Busca "**PowerShell**"
4. Instala la extensión oficial de Microsoft

### Configuración Recomendada

Crea o edita `.vscode/settings.json` en tu proyecto:

```json
{
  "powershell.powerShellDefaultVersion": "PowerShell (x64)",
  "powershell.integratedConsole.showOnStartup": false,
  "editor.formatOnSave": true,
  "files.trimTrailingWhitespace": true
}
```

## Execution Policy

PowerShell tiene políticas de ejecución para scripts:

### Ver Política Actual

```powershell
Get-ExecutionPolicy
```

### Cambiar Política (Como Administrador)

```powershell
# Permitir scripts locales (recomendado)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# O más permisivo (menos seguro)
Set-ExecutionPolicy -ExecutionPolicy Unrestricted -Scope CurrentUser
```

**Políticas disponibles:**
- `Restricted` - No permite scripts (predeterminado)
- `RemoteSigned` - Permite scripts locales, remotos deben estar firmados
- `Unrestricted` - Permite todos los scripts (pregunta confirmación)

## Características Adicionales

### PSReadLine (Mejora la Consola)

Ya viene instalado en PowerShell 7+, pero puedes actualizarlo:

```powershell
Install-Module -Name PSReadLine -Force -AllowPrerelease
```

### Oh My Posh (Terminal Personalizado)

```powershell
# Instalar Oh My Posh
winget install JanDeDobbeleer.OhMyPosh

# Configurar tu perfil
notepad $PROFILE

# Añadir al archivo:
oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\atomic.omp.json" | Invoke-Expression
```

### Módulos Útiles

```powershell
# PSScriptAnalyzer (Linter)
Install-Module -Name PSScriptAnalyzer -Force

# Pester (Testing)
Install-Module -Name Pester -Force

# ImportExcel (Excel sin Excel)
Install-Module -Name ImportExcel -Force
```

## Solución de Problemas

### PowerShell no se Reconoce

Añade PowerShell al PATH:

1. Abre **Variables de entorno**
2. Edita **Path** en variables de usuario
3. Añade: `C:\Program Files\PowerShell\7\`

### Scripts no se Ejecutan

Verifica tu Execution Policy:

```powershell
Get-ExecutionPolicy -List
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Error de Encoding

Establece UTF-8:

```powershell
$OutputEncoding = [console]::InputEncoding = [console]::OutputEncoding = New-Object System.Text.UTF8Encoding
```

## Verificación Final

Ejecuta el script de verificación del curso:

```powershell
cd ruta/al/curso
.\scripts\verify-installation.ps1
```

## Próximos Pasos

¡Instalación completa! Continúa con:
- [Prerequisitos](../prerequisites.md)
- [Roadmap del Curso](../roadmap.md)
- [Módulo 1: Introducción](../../modules/module-01-introduction/README.md)

---

**¿Problemas?** Abre un [issue](https://github.com/xKaitt995/powershell-complete-course/issues) en GitHub.
