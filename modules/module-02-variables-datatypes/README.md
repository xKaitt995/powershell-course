# Módulo 2: Variables y Tipos de Datos

Bienvenido al segundo módulo. Aquí aprenderás a trabajar con datos en PowerShell: variables, tipos de datos, arrays y hashtables.

## 🎯 Objetivos de Aprendizaje

Al completar este módulo, serás capaz de:

- ✅ Declarar y usar variables en PowerShell
- ✅ Trabajar con diferentes tipos de datos
- ✅ Entender y usar variable scopes
- ✅ Manipular arrays y arrayst
- ✅ Crear y usar hashtables
- ✅ Convertir entre tipos de datos

## ⏱️ Tiempo Estimado: 5-7 horas

---

## 📚 Contenido del Módulo

### Lección 1: Variables en PowerShell

#### Declaración de Variables

```powershell
# Sintaxis básica
$variableName = value

# Variables siempre usan el prefijo $
$name = "Leandro"
$age = 25
$isAdmin = $true
$servers = @("Server1", "Server2", "Server3")
```

#### Características de las Variables

- **Tipado dinámico:** No necesitas declarar el tipo
- **Case-insensitive:** `$Name` y `$name` son la misma variable
- **Pueden cambiar de tipo:** Una variable puede cambiar su tipo de datos

```powershell
$miVariable = "texto"     # String
$miVariable = 42          # Ahora es Int
$miVariable = $true       # Ahora es Boolean
```

#### Variable Scopes

PowerShell tiene diferentes ámbitos para variables:

```powershell
# Global: Disponible en todas partes
$Global:companyName = "MyCompany"

# Script: Disponible dentro del script actual
$Script:environment = "Production"

# Local: Disponible solo en el scope actual (default)
$local:tempData = "temp"

# Private: No se hereda a child scopes
$private:secret = "confidential"
```

**Ejemplo práctico:**

```powershell
$global:contador = 0

function Incrementar {
    $global:contador++
    $local:mensaje = "Incrementado"
    Write-Host $mensaje
}

Incrementar
Write-Host $contador        # 1
Write-Host $mensaje         # Error: variable no existe en este scope
```

---

### Lección 2: Tipos de Datos

#### Tipos Comunes

```powershell
[string]      # Texto
[int]         # Enteros de 32-bit
[long]        # Enteros de 64-bit
[double]      # Números con decimales
[bool]        # True/False
[datetime]    # Fecha y hora
[array]       # Colecciones
[hashtable]   # Pares clave-valor
```

#### Type Casting (Conversión de Tipos)

```powershell
# Convertir string a número
$number = [int]"42"

# Convertir string a fecha
$date = [datetime]"2026-02-14"

# Convertir a string
$texto = [string]123

# Verificar tipo
$number.GetType()    # System.Int32
```

#### Automatic Variables (Variables Automáticas)

PowerShell tiene variables especiales ya definidas:

```powershell
$_                  # Objeto actual en el pipeline
$PSVersionTable     # Información de versión de PowerShell
$Error              # Array de errores recientes
$Home               # Directorio home del usuario
$PWD                # Directorio de trabajo actual
$true / $false      # Valores booleanos
$null               # Valor nulo
```

**Ejemplos prácticos:**

```powershell
# Usando $_
Get-Process | Where-Object {$_.CPU -gt 100}

# Ver errores recientes
$Error[0]    # Último error

# Ver versión de PowerShell
$PSVersionTable.PSVersion
```

---

### Lección 3: Arrays y HashTables

#### Arrays

Arrays son colecciones ordenadas de elementos.

```powershell
# Crear array
$fruits = @("Apple", "Banana", "Orange")

# Acceder a elementos (0-indexed)
$fruits[0]          # "Apple"
$fruits[-1]         # "Orange" (último elemento)
$fruits[1..2]       # "Banana", "Orange" (rango)

# Propiedades
$fruits.Length      # 3
$fruits.Count       # 3

# Agregar elementos
$fruits += "Mango"
$fruits += "Grape"

# Arrays multidimensionales
$matriz = @(
    @(1, 2, 3),
    @(4, 5, 6),
    @(7, 8, 9)
)
$matriz[0][1]       # 2
```

**Operaciones con Arrays:**

```powershell
# Buscar en array
$fruits -contains "Apple"        # True
"Apple" -in $fruits              # True

# Filtrar array
$numbers = 1..10
$pares = $numbers | Where-Object {$_ % 2 -eq 0}

# Ordenar
$fruits | Sort-Object
$fruits | Sort-Object -Descending

# Transformar
$numbers | ForEach-Object {$_ * 2}

# Estadísticas
$numbers | Measure-Object -Sum -Average -Maximum -Minimum
```

#### HashTables

HashTables son colecciones de pares clave-valor.

```powershell
# Crear hashtable
$user = @{
    Name = "Leandro"
    Role = "DevOps"
    Level = "Junior"
    Age = 25
}

# Acceder a valores
$user.Name          # "Leandro"
$user["Name"]       # "Leandro" (alternativa)

# Agregar/Modificar
$user.Email = "leandro@example.com"
$user["Phone"] = "123456"
$user.Add("Country", "España")

# Eliminar
$user.Remove("Age")

# Verificar existencia
$user.ContainsKey("Name")       # True
$user.ContainsValue("DevOps")   # True

# Obtener claves y valores
$user.Keys          # Todas las claves
$user.Values        # Todos los valores
```

**HashTable Ordenado:**

```powershell
# HashTables normales no mantienen orden
$normal = @{
    Primero = 1
    Segundo = 2
    Tercero = 3
}

# Usar [ordered] para mantener orden
$ordenado = [ordered]@{
    Primero = 1
    Segundo = 2
    Tercero = 3
}
```

**Iterar HashTable:**

```powershell
foreach ($key in $user.Keys) {
    Write-Host "$key : $($user[$key])"
}

# O usando GetEnumerator
$user.GetEnumerator() | ForEach-Object {
    Write-Host "$($_.Key) = $($_.Value)"
}
```

---

## 💡 Ejemplos Prácticos Completos

### Ejemplo 1: Gestión de Usuarios

```powershell
# Array de usuarios
$users = @(
    @{Name="Ana"; Role="Admin"; Active=$true},
    @{Name="Juan"; Role="User"; Active=$true},
    @{Name="María"; Role="User"; Active=$false}
)

# Filtrar usuarios activos
$activeUsers = $users | Where-Object {$_.Active -eq $true}

# Contar por rol
$users | Group-Object Role | Select-Object Name, Count
```

### Ejemplo 2: Configuración de Servidores

```powershell
# HashTable con configuración
$serverConfig = @{
    Production = @{
        Server = "prod-server-01"
        Port = 443
        SSL = $true
    }
    Development = @{
        Server = "dev-server-01"
        Port = 8080
        SSL = $false
    }
}

# Acceder a configuración
$prodServer = $serverConfig.Production.Server
$devPort = $serverConfig.Development.Port
```

### Ejemplo 3: Procesamiento de Datos

```powershell
# Array de números
$sales = @(150, 200, 175, 300, 250)

# Calcular estadísticas
$stats = $sales | Measure-Object -Sum -Average -Maximum -Minimum

Write-Host "Total: $($stats.Sum)"
Write-Host "Promedio: $($stats.Average)"
Write-Host "Máximo: $($stats.Maximum)"
Write-Host "Mínimo: $($stats.Minimum)"
```

---

## 🧪 Ejercicios Prácticos

1. **Variables Básicas** - Declarar y manipular variables de diferentes tipos
2. **Scope de Variables** - Trabajar con global, script y local scopes
3. **Type Casting** - Convertir entre tipos de datos
4. **Arrays Simple** - Crear y manipular arrays
5. **Arrays Avanzado** - Filtrar, ordenar y transformar arrays
6. **HashTables Básico** - Crear y acceder a hashtables
7. **HashTables Avanzado** - Iterar y manipular hashtables
8. **Proyecto Mini** - Gestión de inventario con arrays y hashtables

**Total:** 12 ejercicios | Tiempo: 4-5 horas

---

## 📝 Quiz del Módulo

[📋 Realizar Quiz](quiz.md) - 12 preguntas | 70% mínimo para aprobar

---

## ✅ Checklist

- [ ] Entiendo qué son las variables y cómo declararlas
- [ ] Puedo usar diferentes scopes de variables
- [ ] Conozco los tipos de datos principales
- [ ] Sé convertir entre tipos de datos
- [ ] Puedo crear y manipular arrays
- [ ] Puedo crear y usar hashtables
- [ ] Completé los 12 ejercicios
- [ ] Aprobé el quiz con 70%+

---

## ➡️ Siguiente Módulo

[Módulo 3: Control de Flujo](../module-03-control-flow/README.md)

---

## 📚 Recursos

- [About Variables](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_variables)
- [About Arrays](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_arrays)
- [About Hash Tables](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_hash_tables)
