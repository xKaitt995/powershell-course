# Módulo 3: Control de Flujo

Domina las estructuras de control que hacen que tus scripts sean dinámicos e inteligentes.

## 🎯 Objetivos

- ✅ Usar condicionales (if/else)
- ✅ Dominar bucles (for, foreach, while)
- ✅ Implementar switch statements
- ✅ Controlar el flujo con break y continue

## ⏱️ Tiempo Estimado: 6-8 horas

---

## 📚 Lección 1: Condicionales (If/Else)

### Sintaxis Básica

```powershell
if ($condition) {
    # código si es verdadero
}
elseif ($anotherCondition) {
    # código si la segunda condición es verdadera
}
else {
    # código si ninguna condición es verdadera
}
```

### Operadores de Comparación

```powershell
-eq    # Igual a (Equal)
-ne    # No igual a (Not Equal)
-gt    # Mayor que (Greater Than)
-lt    # Menor que (Less Than)
-ge    # Mayor o igual (Greater or Equal)
-le    # Menor o igual (Less or Equal)
-like  # Coincidencia con comodines
-match # Coincidencia con regex
```

### Operadores Lógicos

```powershell
-and   # Y lógico
-or    # O lógico
-not   # Negación (también: !)
```

### Ejemplo Práctico

```powershell
$cpu = (Get-Process -Name "explorer").CPU

if ($cpu -gt 100) {
    Write-Host "High CPU usage detected" -ForegroundColor Red
}
elseif ($cpu -gt 50) {
    Write-Host "Moderate CPU usage" -ForegroundColor Yellow
}
else {
    Write-Host "Normal CPU usage" -ForegroundColor Green
}
```

---

## 📚 Lección 2: Bucles

### ForEach Loop

Itera sobre colecciones.

```powershell
# ForEach básico
$servers = @("Server1", "Server2", "Server3")
foreach ($server in $servers) {
    Write-Host "Processing $server"
}

# ForEach-Object (en pipeline)
Get-Process | ForEach-Object {
    Write-Host $_.Name
}

# Alias: %
1..5 | % { $_ * 2 }
```

### For Loop

Loop con contador.

```powershell
for ($i = 0; $i -lt 10; $i++) {
    Write-Host "Iteration $i"
}

# Con incrementos personalizados
for ($i = 0; $i -le 100; $i += 10) {
    Write-Host $i
}

# Countdown
for ($i = 10; $i -gt 0; $i--) {
    Write-Host $i
}
Write-Host "¡Despegue!"
```

### While Loop

Loop mientras una condición sea verdadera.

```powershell
$counter = 0
while ($counter -lt 5) {
    Write-Host $counter
    $counter++
}
```

### Do-While Loop

Ejecuta al menos una vez antes de verificar la condición.

```powershell
do {
    # código ejecuta al menos una vez
} while ($condition)
```

### Break y Continue

```powershell
# Break: salir del loop
for ($i = 0; $i -lt 10; $i++) {
    if ($i -eq 5) {
        break    # Sale del loop en 5
    }
    Write-Host $i
}

# Continue: siguiente iteración
for ($i = 0; $i -lt 10; $i++) {
    if ($i % 2 -eq 0) {
        continue    # Salta números pares
    }
    Write-Host $i   # Solo imprime impares
}
```

---

## 📚 Lección 3: Switch Statements

### Sintaxis Básica

```powershell
$day = "Monday"
switch ($day) {
    "Monday" { 
        Write-Host "Start of the week" 
    }
    "Friday" { 
        Write-Host "Almost weekend!" 
    }
    "Saturday" { 
        Write-Host "Weekend!" 
    }
    "Sunday" { 
        Write-Host "Weekend!" 
    }
    default { 
        Write-Host "Midweek day" 
    }
}
```

### Switch con Múltiples Coincidencias

```powershell
$value = 5
switch ($value) {
    {$_ -lt 10} { "Less than 10" }
    {$_ -gt 0} { "Greater than 0" }
    5 { "Exactly 5" }
}
# Salida: todas las condiciones que coincidan
```

### Switch con Wildcards

```powershell
switch -Wildcard ($filename) {
    "*.txt" { "Text file" }
    "*.log" { "Log file" }
    "*.ps1" { "PowerShell script" }
}
```

### Switch con Regex

```powershell
switch -Regex ($input) {
    "^\d+$" { "Es un número" }
    "^[a-zA-Z]+$" { "Solo letras" }
    default { "Otro tipo" }
}
```

---

## 💡 Ejemplos Completos

### Ejemplo 1: Validador de Password

```powershell
$password = Read-Host "Ingresa password" -AsSecureString

if ($password.Length -lt 8) {
    Write-Host "Password muy corto (mínimo 8 caracteres)"
}
elseif ($password -notmatch '\d') {
    Write-Host "Password debe contener números"
}
elseif ($password -notmatch '[A-Z]') {
    Write-Host "Password debe contener mayúsculas"
}
else {
    Write-Host "Password válido" -ForegroundColor Green
}
```

### Ejemplo 2: Procesamiento de Archivos

```powershell
$files = Get-ChildItem -Path C:\Logs -Filter *.log

foreach ($file in $files) {
    if ($file.Length -gt 10MB) {
        Write-Host "Archivo grande: $($file.Name)"
        # Comprimir o archivar
    }
    elseif ($file.LastWriteTime -lt (Get-Date).AddDays(-30)) {
        Write-Host "Archivo antiguo: $($file.Name)"
        # Mover a archivo
    }
}
```

### Ejemplo 3: Menu Interactivo

```powershell
do {
    Write-Host "`n=== MENU ==="
    Write-Host "1. Ver Procesos"
    Write-Host "2. Ver Servicios"
    Write-Host "3. Ver Espacio en Disco"
    Write-Host "4. Salir"
    
    $opcion = Read-Host "Selecciona opción"
    
    switch ($opcion) {
        1 { Get-Process | Select-Object -First 10 }
        2 { Get-Service | Where-Object {$_.Status -eq "Running"} }
        3 { Get-PSDrive -PSProvider FileSystem }
        4 { Write-Host "Adiós!"; break }
        default { Write-Host "Opción inválida" }
    }
} while ($opcion -ne 4)
```

---

## 🧪 Ejercicios

1-3: Condicionales básicos e intermedios
4-6: Bucles for y foreach
7-9: Bucles while y switch
10-12: Proyecto de calculadora interactiva
13-15: Sistema de menús y validación

**Total:** 15 ejercicios | 5-6 horas

---

## 📝 Quiz

[📋 Realizar Quiz](quiz.md) - 15 preguntas

---

## ✅ Checklist

- [ ] Domino if/elseif/else
- [ ] Uso operadores de comparación
- [ ] Manejo todos los tipos de loops
- [ ] Implemento switch statements
- [ ] Uso break y continue correctamente
- [ ] 15 ejercicios completados
- [ ] Quiz aprobado 70%+

---

## ➡️ Siguiente

[Módulo 4: Funciones y Módulos](../module-04-functions-modules/README.md)
