# Setup Guide - macOS

Esta guía te ayudará a instalar y configurar PowerShell en macOS.

## Requisitos

- macOS 10.13 (High Sierra) o superior
- Homebrew (recomendado) o descargas manuales

## Instalación de PowerShell

### Opción 1: Homebrew (Recomendado)

#### 1. Instalar Homebrew (si no lo tienes)

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

#### 2. Instalar PowerShell

```bash
brew install --cask powershell
```

#### 3. Actualizar PowerShell

```bash
brew upgrade --cask powershell
```

### Opción 2: Paquete PKG

1. Visita: https://github.com/PowerShell/PowerShell/releases
2. Descarga el archivo `.pkg` para macOS (ej: `powershell-7.4.1-osx-x64.pkg`)
3. Abre el archivo descargado
4. Sigue las instrucciones del instalador

### Opción 3: Binarios Directos

```bash
# Descargar y extraer
curl -L -o /tmp/powershell.tar.gz https://github.com/PowerShell/PowerShell/releases/download/v7.4.1/powershell-7.4.1-osx-x64.tar.gz

# Crear directorio
sudo mkdir -p /usr/local/microsoft/powershell/7

# Extraer
sudo tar zxf /tmp/powershell.tar.gz -C /usr/local/microsoft/powershell/7

# Crear enlace simbólico
sudo ln -s /usr/local/microsoft/powershell/7/pwsh /usr/local/bin/pwsh
```

## Verificar Instalación

### Iniciar PowerShell

```bash
pwsh
```

### Comprobar Versión

```powershell
$PSVersionTable
```

Salida esperada:

```
Name                           Value
----                           -----
PSVersion                      7.4.1
PSEdition                      Core
GitCommitId                    7.4.1
OS                             Darwin 23.2.0 Darwin Kernel Version…
Platform                       Unix
PSCompatibleVersions           {1.0, 2.0, 3.0, 4.0…}
PSRemotingProtocolVersion      2.3
SerializationVersion           1.1.0.1
WSManStackVersion              3.0
```

## Configuración del Terminal

### Terminal Nativo de macOS

#### Añadir pwsh al Terminal

1. Abre **Terminal**
2. Ve a **Preferencias** > **Perfiles**
3. En **Shell**, selecciona **Ejecutar comando**
4. Introduce: `/usr/local/bin/pwsh`

### iTerm2 (Recomendado)

#### Instalar iTerm2

```bash
brew install --cask iterm2
```

#### Configurar PowerShell como Shell Predeterminado

1. Abre **iTerm2**
2. Ve a **Preferences** > **Profiles**
3. En **Command**, selecciona **Command**
4. Introduce: `/usr/local/bin/pwsh`

## Visual Studio Code

### Instalar VS Code

```bash
brew install --cask visual-studio-code
```

### Instalar Extensión de PowerShell

```bash
code --install-extension ms-vscode.PowerShell
```

O manualmente:
1. Abre VS Code
2. Ve a **Extensiones** (⌘+Shift+X)
3. Busca "PowerShell"
4. Instala la extensión oficial de Microsoft

### Configuración Recomendada

Edita `~/.vscode/settings.json`:

```json
{
  "terminal.integrated.defaultProfile.osx": "pwsh",
  "powershell.integratedConsole.showOnStartup": false,
  "editor.formatOnSave": true,
  "files.trimTrailingWhitespace": true
}
```

## Perfil de PowerShell

### Ubicación del Perfil

```powershell
$PROFILE
# Salida: /Users/tuusuario/.config/powershell/Microsoft.PowerShell_profile.ps1
```

### Crear Perfil

```powershell
# Crear directorio si no existe
if (!(Test-Path -Path (Split-Path $PROFILE))) {
    New-Item -ItemType Directory -Path (Split-Path $PROFILE) -Force
}

# Crear archivo de perfil
New-Item -ItemType File -Path $PROFILE -Force

# Editar perfil
code $PROFILE
```

### Configuración Básica del Perfil

```powershell
# Personalización del prompt
function prompt {
    $location = Get-Location
    Write-Host "PS " -NoNewline -ForegroundColor Green
    Write-Host "$location" -NoNewline -ForegroundColor Blue
    return "> "
}

# Alias útiles
Set-Alias -Name ll -Value Get-ChildItem
Set-Alias -Name grep -Value Select-String
```

## Oh My Posh (Opcional)

### Instalar Oh My Posh

```bash
brew install jandedobbeleer/oh-my-posh/oh-my-posh
```

### Instalar una Nerd Font

```bash
brew tap homebrew/cask-fonts
brew install --cask font-meslo-lg-nerd-font
```

Configura iTerm2 o Terminal para usar la fuente "MesloLGS NF"

### Configurar en tu Perfil

```powershell
# Editar perfil
code $PROFILE

# Añadir:
oh-my-posh init pwsh --config ~/path/to/theme.json | Invoke-Expression
```

Temas disponibles en: `$(brew --prefix oh-my-posh)/themes/`

## Módulos Útiles

### PSReadLine (Autocompletado Mejorado)

```powershell
Install-Module -Name PSReadLine -AllowPrerelease -Force
```

Añade a tu perfil:

```powershell
Import-Module PSReadLine
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineOption -EditMode Windows
```

### Otros Módulos Recomendados

```powershell
# PSScriptAnalyzer (Linter)
Install-Module -Name PSScriptAnalyzer -Force

# Pester (Testing Framework)
Install-Module -Name Pester -Force -SkipPublisherCheck

# Az PowerShell (Azure)
Install-Module -Name Az -AllowClobber -Force
```

## Permisos y Seguridad

### Execution Policy

En macOS/Linux, la Execution Policy es más permisiva por defecto.

Verifica:

```powershell
Get-ExecutionPolicy
# Salida común: Unrestricted
```

Si necesitas cambiarla:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## Integración con Bash/Zsh

### Añadir pwsh a tu Shell

Si quieres iniciar PowerShell desde bash/zsh:

Edita `~/.zshrc` o `~/.bashrc`:

```bash
# Alias para PowerShell
alias ps='pwsh'
```

## Solución de Problemas

### pwsh no se Encuentra

Verifica la instalación:

```bash
which pwsh
# Debería mostrar: /usr/local/bin/pwsh o /opt/homebrew/bin/pwsh
```

Si no existe, reinstala:

```bash
brew reinstall powershell
```

### Error de Permisos

```bash
sudo chmod +x /usr/local/bin/pwsh
```

### Problemas con Módulos

Verifica la ruta de módulos:

```powershell
$env:PSModulePath -split ':'
```

### PowerShell se Cierra Inmediatamente

Ejecuta con verbose:

```bash
pwsh -NoExit -Verbose
```

## Actualizaciones

### Mantener PowerShell Actualizado

```bash
# Con Homebrew
brew upgrade powershell

# Verificar versión después
pwsh --version
```

## Verificación Final

Ejecuta el script de verificación del curso:

```powershell
cd ruta/al/curso
./scripts/verify-installation.ps1
```

## Próximos Pasos

¡Instalación completa! Continúa con:
- [Prerequisitos](../prerequisites.md)
- [Roadmap del Curso](../roadmap.md)
- [Módulo 1: Introducción](../../modules/module-01-introduction/README.md)

---

**¿Problemas?** Abre un [issue](https://github.com/xKaitt995/powershell-complete-course/issues) en GitHub.
