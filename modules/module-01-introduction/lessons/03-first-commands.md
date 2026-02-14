# Lección 3: Primeros Comandos

## 📖 Introducción

¡Bienvenido a tu primera sesión práctica con PowerShell! En esta lección ejecutarás tus primeros comandos y aprenderás los fundamentos de cómo interactuar con PowerShell de manera efectiva.

## 🎯 Objetivos

- Entender la estructura Verb-Noun de los cmdlets
- Ejecutar comandos esenciales de PowerShell
- Usar `Get-Command`, `Get-Help`, y `Get-Member`
- Comprender y usar el pipeline de objetos
- Navegar y limpiar la consola

---

## 🏗️ Estructura de Cmdlets: Verb-Noun

PowerShell usa un patrón consistente para nombrar comandos:

```
Verb-Noun
```

### Ejemplos

```powershell
Get-Process      # Obtener (Get) procesos (Process)
Stop-Service     # Detener (Stop) servicio (Service)
New-Item         # Crear nuevo (New) elemento (Item)
Set-Location     # Establecer (Set) ubicación (Location)
Remove-Variable  # Eliminar (Remove) variable (Variable)
```

### Verbos Aprobados Comunes

| Verbo | Qué Hace | Ejemplo |
|-------|----------|---------|
| `Get` | Obtiene información | `Get-Process` |
| `Set` | Establece o modifica | `Set-Location` |
| `New` | Crea algo nuevo | `New-Item` |
| `Remove` | Elimina algo | `Remove-Item` |
| `Start` | Inicia algo | `Start-Service` |
| `Stop` | Detiene algo | `Stop-Process` |
| `Out` | Envía output a destino | `Out-File` |
| `Write` | Escribe información | `Write-Host` |

### Ventajas del Patrón Verb-Noun

✅ **Predecible:** Si conoces el patrón, puedes adivinar comandos
✅ **Descubrible:** Fácil buscar comandos relacionados
✅ **Consistente:** Todos siguen las mismas reglas
✅ **Autodocumentado:** El nombre describe la acción

---

## 🔧 Comandos Esenciales

### 1. Get-Command

Lista todos los comandos disponibles.

```powershell
# Listar todos los comandos
Get-Command

# Buscar comandos con un verbo específico
Get-Command -Verb Get

# Buscar comandos con un sustantivo específico
Get-Command -Noun Process

# Buscar con comodines
Get-Command -Name *Service*

# Contar cuántos cmdlets hay
(Get-Command).Count
```

**Ejemplo práctico:**

```powershell
# ¿Qué comandos trabajan con archivos?
Get-Command -Noun File

# Salida:
# Get-FileHash
# Out-File
# Unblock-File
```

### 2. Get-Help

Obtiene ayuda sobre cmdlets y conceptos.

```powershell
# Ayuda básica de un cmdlet
Get-Help Get-Process

# Ayuda detallada
Get-Help Get-Process -Detailed

# Ver ejemplos de uso
Get-Help Get-Process -Examples

# Ayuda completa (todo)
Get-Help Get-Process -Full

# Ayuda online (abre navegador)
Get-Help Get-Process -Online

# Actualizar archivos de ayuda
Update-Help
```

**Tips importantes:**

```powershell
# Buscar ayuda por tema
Get-Help *process*

# Ayuda sobre conceptos
Get-Help about_Variables
Get-Help about_Operators
Get-Help about_If
```

### 3. Get-Member

Inspecciona las propiedades y métodos de objetos.

```powershell
# Ver propiedades y métodos de un objeto
Get-Process | Get-Member

# Solo propiedades
Get-Process | Get-Member -MemberType Property

# Solo métodos
Get-Process | Get-Member -MemberType Method
```

**Ejemplo práctico:**

```powershell
# ¿Qué propiedades tiene un proceso?
Get-Process | Select-Object -First 1 | Get-Member

# Salida muestra:
# - Properties: Name, CPU, Memory, StartTime, etc.
# - Methods: Kill(), WaitForExit(), etc.
```

### 4. Clear-Host

Limpia la consola.

```powershell
# Limpiar pantalla
Clear-Host

# O usa el alias
cls

# O simplemente
clear
```

---

## 🚰 El Pipeline de Objetos

El pipeline (`|`) es una de las características más poderosas de PowerShell.

### Concepto Básico

```powershell
Comando1 | Comando2 | Comando3
```

Los resultados del Comando1 se pasan como entrada al Comando2, y así sucesivamente.

### Diferencia Clave: Objetos, no Texto

**Bash/CMD (pasa texto):**
```bash
ps aux | grep python
# Pasa texto que debes parsear
```

**PowerShell (pasa objetos):**
```powershell
Get-Process | Where-Object {$_.Name -like "*python*"}
# Pasa objetos completos con propiedades y métodos
```

### Ejemplos Prácticos

#### Ejemplo 1: Filtrar Procesos

```powershell
# Procesos con alto uso de CPU
Get-Process | Where-Object {$_.CPU -gt 10}
```

#### Ejemplo 2: Seleccionar Propiedades

```powershell
# Mostrar solo Name y CPU de procesos
Get-Process | Select-Object Name, CPU
```

#### Ejemplo 3: Ordenar Resultados

```powershell
# Top 10 procesos por uso de memoria
Get-Process | 
  Sort-Object WorkingSet -Descending | 
  Select-Object -First 10 Name, @{N='MemoryMB';E={$_.WorkingSet / 1MB -as [int]}}
```

#### Ejemplo 4: Exportar a CSV

```powershell
# Exportar procesos a archivo
Get-Process | 
  Select-Object Name, CPU, WorkingSet | 
  Export-Csv -Path procesos.csv -NoTypeInformation
```

### El Variable `$_`

Representa el **objeto actual** en el pipeline.

```powershell
# $_ representa cada proceso
Get-Process | Where-Object {$_.CPU -gt 10}

# Equivalente a:
Get-Process | Where-Object CPU -gt 10  # PowerShell 3.0+
```

---

## 💡 Comandos de Navegación

### Ubicación y Directorios

```powershell
# Ver directorio actual
Get-Location    # o su alias: pwd

# Cambiar directorio
Set-Location C:\Users    # o su alias: cd

# Listar contenido
Get-ChildItem    # o sus aliases: ls, dir

# Volver al directorio anterior
Set-Location -    # como cd - en bash

# Ir al home
Set-Location ~
```

### Trabajando con Archivos

```powershell
# Crear archivo
New-Item -Path test.txt -ItemType File

# Crear directorio
New-Item -Path MiCarpeta -ItemType Directory

# Leer archivo
Get-Content test.txt

# Escribir en archivo
"Hola PowerShell" | Out-File test.txt

# Agregar al archivo
"Línea adicional" | Add-Content test.txt

# Eliminar archivo
Remove-Item test.txt
```

---

## 🎓 Ejemplos Completos para Practicar

### Ejemplo 1: Exploración Básica

```powershell
# 1. Ver tu versión de PowerShell
$PSVersionTable

# 2. Limpiar pantalla
Clear-Host

# 3. Ver dónde estás
Get-Location

# 4. Listar archivos
Get-ChildItem

# 5. Ver procesos en ejecución
Get-Process

# 6. Ver servicios
Get-Service
```

### Ejemplo 2: Usando el Pipeline

```powershell
# Servicios detenidos
Get-Service | Where-Object {$_.Status -eq "Stopped"}

# Top 5 procesos por uso de CPU
Get-Process | 
  Sort-Object CPU -Descending | 
  Select-Object -First 5 Name, CPU

# Archivos grandes en el directorio actual
Get-ChildItem | 
  Where-Object {$_.Length -gt 1MB} | 
  Sort-Object Length -Descending
```

### Ejemplo 3: Obteniendo Información del Sistema

```powershell
# Información del SO
Get-ComputerInfo | Select-Object WindowsVersion, OsArchitecture

# Espacio en discos
Get-PSDrive -PSProvider FileSystem

# Variables de entorno
Get-ChildItem Env:

# Procesos de un usuario específico
Get-Process | Where-Object {$_.UserName -like "*tuusuario*"}
```

---

## 🔑 Conceptos Clave

### Aliases

PowerShell tiene aliases (atajos) para comandos comunes:

```powershell
# Ver todos los aliases
Get-Alias

# Aliases comunes:
ls    → Get-ChildItem
dir   → Get-ChildItem
cd    → Set-Location
pwd   → Get-Location
cls   → Clear-Host
cat   → Get-Content
cp    → Copy-Item
mv    → Move-Item
rm    → Remove-Item
```

**Crear tu propio alias:**

```powershell
Set-Alias -Name np -Value notepad
np archivo.txt    # Abre en Notepad
```

### Tab Completion

PowerShell tiene autocompletado inteligente:

```powershell
# Escribe y presiona Tab
Get-Proc<Tab>         # Completa a Get-Process
Get-Service -N<Tab>   # Completa a -Name
```

### Parámetros

Los cmdlets aceptan parámetros:

```powershell
# Parámetro nombrado
Get-Process -Name chrome

# Parámetro posicional
Get-Process chrome    # Nombre es el primer parámetro

# Múltiples parámetros
Get-Service -Name W3SVC -ComputerName localhost
```

---

## ✅ Práctica Guiada

Ejecuta estos comandos y observa los resultados:

```powershell
# 1. Busca ayuda sobre Get-Process
Get-Help Get-Process -Examples

# 2. Lista todos los cmdlets que empiezan con Get
Get-Command -Verb Get

# 3. Obtén procesos y mira sus propiedades
Get-Process | Get-Member

# 4. Top 3 procesos por uso de memoria
Get-Process | 
  Sort-Object WorkingSet -Descending | 
  Select-Object -First 3 Name, @{N='MemoryMB';E={[int]($_.WorkingSet / 1MB)}}

# 5. Servicios que contienen "Windows" en el nombre
Get-Service | Where-Object {$_.DisplayName -like "*Windows*"}

# 6. Crear y leer un archivo
"Mi primer script PowerShell" | Out-File test.txt
Get-Content test.txt
Remove-Item test.txt
```

---

## 📊 Cheatsheet de Comandos Básicos

| Tarea | Comando |
|-------|---------|
| Listar comandos | `Get-Command` |
| Ayuda | `Get-Help <comando>` |
| Inspeccionar objeto | `Get-Member` |
| Limpiar pantalla | `Clear-Host` |
| Directorio actual | `Get-Location` |
| Cambiar directorio | `Set-Location <ruta>` |
| Listar archivos | `Get-ChildItem` |
| Procesos | `Get-Process` |
| Servicios | `Get-Service` |
| Variables de entorno | `Get-ChildItem Env:` |

---

## ✅ Resumen

En esta lección aprendiste:

- ✅ Los cmdlets siguen el patrón Verb-Noun
- ✅ `Get-Command` lista comandos disponibles
- ✅ `Get-Help` proporciona ayuda y ejemplos
- ✅ `Get-Member` inspecciona propiedades y métodos
- ✅ El pipeline (`|`) pasa objetos entre comandos
- ✅ `$_` representa el objeto actual en el pipeline
- ✅ PowerShell tiene aliases para compatibilidad con otros shells

---

## 🎯 Autoevaluación

1. ¿Cuál es la diferencia entre `Get-Command` y `Get-Help`?
2. ¿Qué hace el símbolo `|` (pipeline)?
3. ¿Qué es `$_`?
4. ¿Cómo ves solo las propiedades de un objeto?
5. ¿Cómo obtienes los top 5 procesos por CPU?

<details>
<summary>Ver respuestas</summary>

1. `Get-Command` lista cmdlets disponibles; `Get-Help` muestra ayuda de un cmdlet específico
2. El pipeline pasa objetos del comando anterior al siguiente
3. `$_` representa el objeto actual que pasa por el pipeline
4. `Get-Process | Get-Member -MemberType Property` o `Get-Process | Select-Object Name, CPU`
5. `Get-Process | Sort-Object CPU -Descending | Select-Object -First 5`

</details>

---

## ➡️ Próximos Pasos

¡Felicidades! Completaste el Módulo 1. Ahora tienes las bases para comenzar a programar en PowerShell.

**Completa:**
- [Ejercicios del Módulo 1](../exercises/) (10 ejercicios)
- [Quiz del Módulo 1](../quiz.md)

**Continúa con:**
[Módulo 2: Variables y Tipos de Datos](../../module-02-variables-datatypes/README.md)

---

## 📖 Recursos Adicionales

- [About Command Syntax](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_command_syntax)
- [About Pipelines](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_pipelines)
- [PowerShell Cmdlet Overview](https://learn.microsoft.com/powershell/scripting/developer/cmdlet/cmdlet-overview)
