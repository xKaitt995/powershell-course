# Lección 2: Instalación y Configuración

## 📖 Introducción

Antes de comenzar a programar en PowerShell, necesitamos tener el entorno correctamente instalado y configurado. En esta lección aprenderás a instalar PowerShell en tu sistema operativo y configurar un entorno de desarrollo productivo.

## 🎯 Objetivos

- Entender las diferencias entre Windows PowerShell y PowerShell Core/7+
- Instalar PowerShell en tu sistema operativo
- Configurar un editor de código (VS Code)
- Entender y configurar Execution Policies

---

## 📊 Opciones de Instalación

### Windows PowerShell (Preinstalado)

**Características:**
- ✅ Preinstalado en Windows 10 y 11
- ⚠️ Versión 5.1 es la final (no más actualizaciones)
- ❌ Limitado solo a Windows
- ❌ Basado en .NET Framework (legacy)

**Cuándo usarlo:**
- Scripts legacy que dependen de .NET Framework
- Entornos corporativos que no permiten PowerShell 7+
- Compatibilidad con módulos antiguos

### PowerShell 7+ (Recomendado) ⭐

**Características:**
- ✅ Cross-platform (Windows, Linux, macOS)
- ✅ Open-source
- ✅ Desarrollo activo y actualizaciones frecuentes
- ✅ Basado en .NET Core/.NET 6+
- ✅ Mejor rendimiento
- ✅ Nuevas características

**Cuándo usarlo:**
- Nuevos proyectos y scripts
- Automatización moderna
- Trabajo cross-platform
- Desarrollo con las últimas características

> **Recomendación del curso:** Instala PowerShell 7+ para seguir este curso.

---

## 🖥️ Instalación por Sistema Operativo

### Windows

Consulta la [guía detallada de instalación para Windows](../../../docs/setup/windows-setup.md) que incluye:

- Instalación con Microsoft Store
- Instalación con winget
- Instalación con MSI
- Configuración de Windows Terminal
- Configuración de VS Code

**Instalación Rápida:**

```powershell
# Usando winget (recomendado)
winget install Microsoft.PowerShell

# Verificar instalación
pwsh --version
```

### macOS

Consulta la [guía detallada de instalación para macOS](../../../docs/setup/macos-setup.md) que incluye:

- Instalación con Homebrew
- Configuración de iTerm2
- Oh My Posh y personalización
- VS Code setup

**Instalación Rápida:**

```bash
# Usando Homebrew
brew install --cask powershell

# Verificar instalación
pwsh --version
```

### Linux

Consulta la [guía detallada de instalación para Linux](../../../docs/setup/linux-setup.md) que incluye instalación para:

- Ubuntu/Debian
- Fedora/CentOS
- Arch Linux
- openSUSE

**Instalación Rápida (Ubuntu):**

```bash
# Usando snap
sudo snap install powershell --classic

# Verificar instalación
pwsh --version
```

---

## 🔍 Verificar tu Instalación

Después de instalar, ejecuta PowerShell y verifica la versión:

```powershell
# Ver información completa
$PSVersionTable
```

**Salida esperada:**

```
Name                           Value
----                           -----
PSVersion                      7.4.1
PSEdition                      Core
GitCommitId                    7.4.1
OS                             Windows/Linux/macOS
Platform                       Win32NT/Unix
PSCompatibleVersions           {1.0, 2.0, 3.0, 4.0…}
```

**Puntos clave:**
- `PSVersion` debe ser 7.0 o superior
- `PSEdition` debe ser "Core"

---

## 🛠️ Editores Recomendados

### Visual Studio Code (Recomendado) ⭐

**Por qué VS Code:**
- ✅ Extensión oficial de PowerShell de Microsoft
- ✅ IntelliSense y autocompletado
- ✅ Debugging integrado
- ✅ Terminal integrada
- ✅ Git integration
- ✅ Gratuito y cross-platform

**Instalación:**

```powershell
# Windows
winget install Microsoft.VisualStudioCode

# macOS
brew install --cask visual-studio-code

# Linux
sudo snap install code --classic
```

**Extensión de PowerShell:**

1. Abre VS Code
2. Ve a Extensions (Ctrl+Shift+X)
3. Busca "PowerShell"
4. Instala la extensión oficial de Microsoft

O desde la terminal:

```bash
code --install-extension ms-vscode.PowerShell
```

### Otros Editores

#### Windows PowerShell ISE (Legacy)
- ⚠️ Solo para Windows PowerShell 5.1
- ⚠️ No recibe actualizaciones
- ❌ No recomendado para nuevos proyectos

#### Otros Editores Soportados
- Sublime Text con paquete PowerShell
- Atom con sintaxis PowerShell
- Vim/Neovim con plugins

---

## 🔐 Execution Policy

PowerShell tiene políticas de seguridad para prevenir la ejecución de scripts maliciosos.

### ¿Qué es Execution Policy?

Es una característica de seguridad que controla qué scripts pueden ejecutarse.

### Niveles de Políticas

| Política | Descripción | Uso |
|----------|-------------|-----|
| `Restricted` | No permite scripts | Predeterminado en Windows |
| `AllSigned` | Solo scripts firmados | Entornos muy seguros |
| `RemoteSigned` | Scripts locales OK, remotos firmados | **Recomendado** |
| `Unrestricted` | Todos los scripts (pregunta confirmación) | Desarrollo local |
| `Bypass` | Sin restricciones ni avisos | CI/CD pipelines |

### Ver Política Actual

```powershell
Get-ExecutionPolicy
```

### Cambiar Política (Recomended)

```powershell
# Para el usuario actual (recomendado para el curso)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Verificar
Get-ExecutionPolicy -List
```

**Salida:**

```
Scope          ExecutionPolicy
-----          ---------------
MachinePolicy  Undefined
UserPolicy     Undefined
Process        Undefined
CurrentUser    RemoteSigned
LocalMachine   Undefined
```

> **Nota:** En macOS y Linux, la política por defecto es más permisiva.

---

## ⚙️ Configuración de VS Code

### Settings Recomendados

Crea o edita `.vscode/settings.json` en tu carpeta del curso:

```json
{
  "powershell.powerShellDefaultVersion": "PowerShell (x64)",
  "powershell.integratedConsole.showOnStartup": false,
  "editor.formatOnSave": true,
  "editor.tabSize": 4,
  "files.trimTrailingWhitespace": true,
  "files.insertFinalNewline": true,
  "files.encoding": "utf8"
}
```

### Atajos de Teclado Útiles

| Atajo | Acción |
|-------|--------|
| `F5` | Ejecutar script |
| `F8` | Ejecutar selección |
| `Ctrl+Shift+P` | Command Palette |
| `Ctrl+Space` | IntelliSense |
| ``Ctrl+` `` | Toggle terminal |

---

## 🎨 Personalización Opcional

### Oh My Posh (Terminal Bonito)

Oh My Posh hace que tu terminal se vea profesional.

**Instalación:**

```powershell
# Windows
winget install JanDeDobbeleer.OhMyPosh

# macOS
brew install jandedobbeleer/oh-my-posh/oh-my-posh

# Linux
sudo wget https://github.com/JanDeDobbeleer/oh-my-posh/releases/latest/download/posh-linux-amd64 -O /usr/local/bin/oh-my-posh
sudo chmod +x /usr/local/bin/oh-my-posh
```

**Configurar en tu perfil:**

```powershell
# Editar perfil
code $PROFILE

# Añadir esta línea
oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\atomic.omp.json" | Invoke-Expression
```

### PSReadLine (Autocompletado Mejorado)

Ya viene con PowerShell 7+, pero puedes actualizarlo:

```powershell
Install-Module -Name PSReadLine -AllowPrerelease -Force

# Añadir a tu perfil
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView
```

---

## 🧪 Verificación Final

Ejecuta el script de verificación del curso:

```powershell
# Navega a la carpeta del curso
cd ruta/al/curso

# Ejecuta el script
./scripts/verify-installation.ps1
```

Deberías ver:

```
✓ PowerShell 7+ detectado
✓ Execution Policy permite ejecutar scripts
✓ Módulos esenciales presentes
✓ Entorno detectado correctamente
✓ Comandos básicos funcionan

¡TODO LISTO!
```

---

## ✅ Checklist de Configuración

Marca lo que has completado:

- [ ] PowerShell 7+ instalado
- [ ] Ejecución de `pwsh` funciona
- [ ] VS Code instalado
- [ ] Extensión de PowerShell instalada en VS Code
- [ ] Execution Policy configurada
- [ ] Script de verificación ejecutado exitosamente
- [ ] (Opcional) Oh My Posh configurado
- [ ] (Opcional) PSReadLine actualizado

---

## 🐛 Solución de Problemas Comunes

### PowerShell no se encuentra

**Windows:**
```powershell
# Añadir al PATH
$env:Path += ";C:\Program Files\PowerShell\7\"
```

**macOS/Linux:**
```bash
# Verificar ubicación
which pwsh

# Crear enlace simbólico si es necesario
sudo ln -s /opt/microsoft/powershell/7/pwsh /usr/local/bin/pwsh
```

### Scripts no se ejecutan

```powershell
# Verificar política
Get-ExecutionPolicy

# Cambiar si es necesario
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### VS Code no reconoce PowerShell

1. Reinstala la extensión de PowerShell
2. Recarga VS Code (Ctrl+Shift+P → Reload Window)
3. Verifica que pwsh está en el PATH

---

## 📚 Recursos Adicionales

- [Guía de instalación Windows](../../../docs/setup/windows-setup.md)
- [Guía de instalación macOS](../../../docs/setup/macos-setup.md)
- [Guía de instalación Linux](../../../docs/setup/linux-setup.md)
- [Documentación oficial de instalación](https://learn.microsoft.com/powershell/scripting/install/installing-powershell)

---

## ➡️ Siguiente Lección

Ahora que tienes todo configurado, ¡es hora de ejecutar tus primeros comandos!

**Continúa con:** [Lección 3: Primeros Comandos](03-first-commands.md)
