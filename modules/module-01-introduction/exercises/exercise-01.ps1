<#
.SYNOPSIS
    Ejercicio 1: Explorando Cmdlets Básicos

.DESCRIPTION
    En este ejercicio aprenderás a usar Get-Command y Get-Help
    para explorar los cmdlets disponibles en PowerShell y familiarizarte
    con el sistema de autodescubrimiento.

.LEVEL
    Principiante

.OBJECTIVES
    - Listar cmdlets disponibles en el sistema
    - Filtrar cmdlets por verbo y sustantivo
    - Usar Get-Help para obtener información detallada
    - Encontrar comandos relacionados con un tema

.INSTRUCTIONS
    Completa cada sección escribiendo el código necesario.
    Compara tus respuestas con el archivo de soluciones cuando termines.

.ESTIMATED_TIME
    20-30 minutos

.AUTHOR
    Leandro Narros - PowerShell Complete Course
#>

# ==============================================================================
# PARTE 1: Explorando Get-Command
# ==============================================================================

Write-Host "=== PARTE 1: Get-Command ===" -ForegroundColor Cyan

# Ejercicio 1.1: Listar TODOS los cmdlets disponibles
# HINT: Get-Command sin parámetros muestra todos los comandos
# TODO: Escribe tu código aquí



# Ejercicio 1.2: Contar cuántos cmdlets hay en total
# HINT: Usa Measure-Object o la propiedad .Count
# TODO: Escribe tu código aquí



# Ejercicio 1.3: Listar solo los cmdlets que empiezan con "Get"
# HINT: Usa el parámetro -Verb
# TODO: Escribe tu código aquí



# Ejercicio 1.4: Contar cuántos cmdlets tienen el verbo "New"
# TODO: Escribe tu código aquí



# Ejercicio 1.5: Listar los cmdlets que trabajan con "Process"
# HINT: Usa el parámetro -Noun
# TODO: Escribe tu código aquí



# ==============================================================================
# PARTE 2: Usando Get-Help
# ==============================================================================

Write-Host "`n=== PARTE 2: Get-Help ===" -ForegroundColor Cyan

# Ejercicio 2.1: Obtener ayuda básica del cmdlet Get-Process
# TODO: Escribe tu código aquí



# Ejercicio 2.2: Obtener ayuda detallada de Get-Service (incluye ejemplos)
# HINT: Usa el parámetro -Detailed o -Examples
# TODO: Escribe tu código aquí



# Ejercicio 2.3: Ver ejemplos de uso de Get-ChildItem
# HINT: Usa el parámetro -Examples
# TODO: Escribe tu código aquí



# Ejercicio 2.4: Obtener ayuda completa de Get-Help (meta!)
# HINT: Usa el parámetro -Full
# TODO: Escribe tu código aquí



# ==============================================================================
# PARTE 3: Buscando Cmdlets por Tema
# ==============================================================================

Write-Host "`n=== PARTE 3: Búsqueda por Tema ===" -ForegroundColor Cyan

# Ejercicio 3.1: Encontrar todos los cmdlets relacionados con "Service"
# HINT: Usa Get-Command con un comodín (*)
# TODO: Escribe tu código aquí



# Ejercicio 3.2: Encontrar cmdlets relacionados con "Event" y "Log"
# TODO: Escribe tu código aquí



# Ejercicio 3.3: Listar cmdlets que empiezan con "Set" y terminan con "Item"
# TODO: Escribe tu código aquí



# ==============================================================================
# PARTE 4: Filtrando y Formateando Resultados
# ==============================================================================

Write-Host "`n=== PARTE 4: Filtrado Avanzado ===" -ForegroundColor Cyan

# Ejercicio 4.1: Listar los primeros 10 cmdlets ordenados alfabéticamente
# HINT: Usa Select-Object -First
# TODO: Escribe tu código aquí



# Ejercicio 4.2: Obtener solo el nombre y tipo de los cmdlets "Get-*"
# HINT: Usa Select-Object para elegir propiedades
# TODO: Escribe tu código aquí



# Ejercicio 4.3: Agrupar cmdlets por su verbo
# HINT: Usa Group-Object
# TODO: Escribe tu código aquí



# ==============================================================================
# PARTE 5: Desafío Final
# ==============================================================================

Write-Host "`n=== DESAFÍO FINAL ===" -ForegroundColor Yellow

<#
DESAFÍO:
Crea un script que:
1. Cuente cuántos cmdlets hay de cada verbo (Get, Set, New, Remove, etc.)
2. Muestre los 5 verbos más comunes
3. Exporte el resultado a un archivo CSV

BONUS:
- Muestra el resultado en formato tabla
- Incluye un gráfico de barras simple usando caracteres
#>

# TODO: Escribe tu código aquí







# ==============================================================================
# REFLEXIÓN
# ==============================================================================

<#
Después de completar este ejercicio, deberías poder responder:

1. ¿Cómo puedo ver todos los comandos disponibles?
2. ¿Cómo obtengo ayuda sobre un cmdlet específico?
3. ¿Qué es el patrón Verb-Noun y por qué es útil?
4. ¿Cómo busco cmdlets relacionados con un tema?

Revisa tus respuestas con el archivo de soluciones.
#>

# ==============================================================================
# NOTAS
# ==============================================================================

<#
COMANDOS CLAVE APRENDIDOS:
- Get-Command         : Lista cmdlets disponibles
- Get-Help           : Obtiene ayuda de cmdlets
- Select-Object      : Selecciona propiedades específicas
- Measure-Object     : Cuenta, suma, promedia objetos
- Group-Object       : Agrupa objetos por propiedad

PRÓXIMO EJERCICIO:
Ejercicio 2: Usando Get-Help en profundidad
#>
