# Setup Guide - Linux

Esta guía te ayudará a instalar y configurar PowerShell en distribuciones Linux.

## Distribuciones Soportadas

PowerShell funciona en:
- Ubuntu 20.04+
- Debian 10+
- CentOS/RHEL 7+
- Fedora 36+
- openSUSE 15+
- Arch Linux
- Kali Linux

## Instalación

### Ubuntu / Debian

#### Ubuntu 22.04 / 23.04 / 24.04

```bash
# Actualizar lista de paquetes
sudo apt-get update

# Instalar prerequisitos
sudo apt-get install -y wget apt-transport-https software-properties-common

# Descargar el paquete de Microsoft
wget -q "https://packages.microsoft.com/config/ubuntu/$(lsb_release -rs)/packages-microsoft-prod.deb"

# Registrar el repositorio de Microsoft
sudo dpkg -i packages-microsoft-prod.deb

# Actualizar lista de paquetes
sudo apt-get update

# Instalar PowerShell
sudo apt-get install -y powershell

# Limpiar
rm packages-microsoft-prod.deb
```

#### Debian 11 / 12

```bash
# Instalar prerequisitos
sudo apt-get update
sudo apt-get install -y wget

# Descargar el paquete
wget https://packages.microsoft.com/config/debian/11/packages-microsoft-prod.deb
sudo dpkg -i packages-microsoft-prod.deb

# Instalar PowerShell
sudo apt-get update
sudo apt-get install -y powershell
```

#### Usando Snap (Universal)

```bash
sudo snap install powershell --classic
```

### Fedora

```bash
# Añadir repositorio de Microsoft
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
curl https://packages.microsoft.com/config/rhel/7/prod.repo | sudo tee /etc/yum.repos.d/microsoft.repo

# Instalar PowerShell
sudo dnf install -y powershell
```

### CentOS / RHEL

```bash
# Registrar repositorio de Microsoft
curl https://packages.microsoft.com/config/rhel/7/prod.repo | sudo tee /etc/yum.repos.d/microsoft.repo

# Instalar PowerShell
sudo yum install -y powershell
```

### Arch Linux

```bash
# Usando yay (AUR helper)
yay -S powershell-bin

# O usando paru
paru -S powershell-bin
```

### openSUSE

```bash
# Añadir repositorio
sudo zypper ar https://packages.microsoft.com/rhel/7/prod/ microsoft

# Refrescar
sudo zypper ref

# Instalar
sudo zypper in powershell
```

## Verificar Instalación

### Iniciar PowerShell

```bash
pwsh
```

### Verificar Versión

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
OS                             Linux 5.15.0-91-generic #101-Ubuntu
Platform                       Unix
PSCompatibleVersions           {1.0, 2.0, 3.0, 4.0…}
PSRemotingProtocolVersion      2.3
SerializationVersion           1.1.0.1
WSManStackVersion              3.0
```

## Configuración del Terminal

### Bash

Añade a `~/.bashrc`:

```bash
# Alias para PowerShell
alias ps='pwsh'

# Iniciar PowerShell por defecto (opcional)
# exec pwsh
```

Recargar:

```bash
source ~/.bashrc
```

### Zsh

Añade a `~/.zshrc`:

```bash
# Alias para PowerShell
alias ps='pwsh'
```

Recargar:

```bash
source ~/.zshrc
```

### Fish

```bash
# Crear alias
alias ps='pwsh'
funcsave ps
```

## Visual Studio Code

### Instalación

#### Ubuntu/Debian (usando .deb)

```bash
# Descargar e instalar VS Code
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
sudo install -D -o root -g root -m 644 packages.microsoft.gpg /etc/apt/keyrings/packages.microsoft.gpg
sudo sh -c 'echo "deb [arch=amd64,arm64,armhf signed-by=/etc/apt/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list'

sudo apt update
sudo apt install code
```

#### Usando Snap

```bash
sudo snap install code --classic
```

### Instalar Extensión de PowerShell

```bash
code --install-extension ms-vscode.PowerShell
```

### Configuración

Edita `~/.config/Code/User/settings.json`:

```json
{
  "terminal.integrated.defaultProfile.linux": "pwsh",
  "powershell.integratedConsole.showOnStartup": false,
  "editor.formatOnSave": true
}
```

## Perfil de PowerShell

### Ubicación

```powershell
$PROFILE
# Salida: /home/usuario/.config/powershell/Microsoft.PowerShell_profile.ps1
```

### Crear Perfil

```powershell
# Crear directorio
mkdir -p $(Split-Path $PROFILE)

# Crear archivo
touch $PROFILE

# Editar
nano $PROFILE
# o
code $PROFILE
```

### Ejemplo de Perfil

```powershell
# ~/.config/powershell/Microsoft.PowerShell_profile.ps1

# Personalizar prompt
function prompt {
    $location = Get-Location
    Write-Host "[" -NoNewline -ForegroundColor DarkGray
    Write-Host "PS" -NoNewline -ForegroundColor Green
    Write-Host "] " -NoNewline -ForegroundColor DarkGray
    Write-Host "$location" -NoNewline -ForegroundColor Blue
    return " > "
}

# Alias útiles
Set-Alias -Name ll -Value Get-ChildItem
Set-Alias -Name grep -Value Select-String
Set-Alias -Name vim -Value vi

# Variables de entorno
$env:EDITOR = "nano"
```

## Oh My Posh

### Instalación

```bash
# Método 1: usando curl
sudo wget https://github.com/JanDeDobbeleer/oh-my-posh/releases/latest/download/posh-linux-amd64 -O /usr/local/bin/oh-my-posh
sudo chmod +x /usr/local/bin/oh-my-posh

# Método 2: usando Homebrew en Linux
brew install jandedobbeleer/oh-my-posh/oh-my-posh
```

### Instalar Nerd Font

```bash
# Descargar Meslo Nerd Font
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.1.1/Meslo.zip
unzip Meslo.zip
rm Meslo.zip

# Actualizar cache de fuentes
fc-cache -fv
```

Configura tu terminal para usar "MesloLGS NF"

### Configurar en Perfil

```powershell
# Añadir a $PROFILE
oh-my-posh init pwsh --config ~/.poshthemes/atomic.omp.json | Invoke-Expression
```

## Módulos Útiles

### PSReadLine

```powershell
Install-Module -Name PSReadLine -AllowPrerelease -Force
```

Añade a tu perfil:

```powershell
Import-Module PSReadLine
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView
```

### Otros Módulos

```powershell
# PSScriptAnalyzer
Install-Module -Name PSScriptAnalyzer -Force

# Pester
Install-Module -Name Pester -Force -SkipPublisherCheck

# Az CLI (Azure)
Install-Module -Name Az -AllowClobber -Force
```

## Permisos

### Execution Policy

En Linux, la política de ejecución por defecto es permisiva:

```powershell
Get-ExecutionPolicy
# Salida común: Unrestricted o RemoteSigned
```

## Configuración SSH

Para usar PowerShell Remoting sobre SSH:

```bash
# Instalar OpenSSH Server
sudo apt-get install openssh-server

# Habilitar y arrancar
sudo systemctl enable ssh
sudo systemctl start ssh

# Editar configuración SSH
sudo nano /etc/ssh/sshd_config

# Añadir o asegurar:
# Subsystem powershell /usr/bin/pwsh -sshs -NoLogo

# Reiniciar SSH
sudo systemctl restart ssh
```

## Solución de Problemas

### pwsh no se Encuentra

```bash
which pwsh
# Si no encuentra, reinstalar o añadir al PATH

export PATH=$PATH:/usr/bin
```

### Error de Permisos

```bash
sudo chmod +x /usr/bin/pwsh
```

### Problemas con Snap

```bash
# Eliminar versión snap
sudo snap remove powershell

# Reinstalar usando apt
sudo apt-get install -y powershell
```

### Librerías Faltantes

```bash
# Ubuntu/Debian
sudo apt-get install -y libicu70 libssl3

# Fedora
sudo dnf install -y icu openssl
```

## Actualización

### Ubuntu/Debian

```bash
sudo apt-get update
sudo apt-get upgrade powershell
```

### Fedora

```bash
sudo dnf upgrade powershell
```

### Snap

```bash
sudo snap refresh powershell
```

## Verificación Final

```powershell
cd /ruta/al/curso
./scripts/verify-installation.ps1
```

## Próximos Pasos

¡Instalación completa! Continúa con:
- [Prerequisitos](../prerequisites.md)
- [Roadmap del Curso](../roadmap.md)
- [Módulo 1: Introducción](../../modules/module-01-introduction/README.md)

---

**¿Problemas?** Abre un [issue](https://github.com/xKaitt995/powershell-complete-course/issues) en GitHub.
