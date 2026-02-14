# Contributing to PowerShell Complete Course

¡Gracias por tu interés en contribuir! 🎉

Este proyecto es open source y cualquier contribución es bienvenida. Ya sea que reportes un bug, sugieras una mejora, o contribuyas con código, tu ayuda es muy apreciada.

## 🤝 Formas de Contribuir

### 1. Reportar Bugs o Problemas

Si encuentras un error o algo que no funciona:

1. **Verifica** que el problema no haya sido reportado previamente en [Issues](https://github.com/xKaitt995/powershell-complete-course/issues)
2. **Crea un nuevo issue** usando la plantilla de bug report
3. **Incluye**:
   - Descripción clara del problema
   - Pasos para reproducirlo
   - Resultado esperado vs resultado actual
   - Tu versión de PowerShell (`$PSVersionTable`)
   - Sistema operativo

### 2. Sugerir Mejoras o Nuevas Funciones

¿Tienes una idea para mejorar el curso?

1. **Revisa** los issues existentes para ver si ya fue sugerido
2. **Crea un nuevo issue** con la etiqueta `enhancement`
3. **Describe**:
   - Qué mejora propones
   - Por qué sería útil
   - Cómo podría implementarse (opcional)

### 3. Mejorar la Documentación

La documentación siempre puede mejorar:

- Corregir errores ortográficos o gramaticales
- Clarificar explicaciones confusas
- Añadir ejemplos adicionales
- Mejorar el formato y la estructura

### 4. Contribuir con Código

#### Proceso para Pull Requests

1. **Fork** el repositorio
2. **Clona** tu fork localmente
   ```bash
   git clone https://github.com/TU_USUARIO/powershell-complete-course.git
   cd powershell-complete-course
   ```
3. **Crea una rama** para tu contribución
   ```bash
   git checkout -b feature/nueva-leccion
   # o
   git checkout -b fix/corregir-ejercicio
   ```
4. **Haz tus cambios** siguiendo las [guías de estilo](#style-guidelines)
5. **Commit** tus cambios con mensajes descriptivos
   ```bash
   git commit -m "feat: añadir ejercicio avanzado de funciones"
   ```
6. **Push** a tu fork
   ```bash
   git push origin feature/nueva-leccion
   ```
7. **Crea un Pull Request** desde GitHub

#### Convenciones de Commit

Usamos [Conventional Commits](https://www.conventionalcommits.org/):

- `feat:` Nueva funcionalidad o lección
- `fix:` Corrección de errores
- `docs:` Cambios en documentación
- `style:` Formato, sin cambios de funcionalidad
- `refactor:` Refactorización de código
- `test:` Añadir o modificar tests
- `chore:` Tareas de mantenimiento

Ejemplos:
```
feat: añadir módulo de Azure Automation
fix: corregir solución del ejercicio 3 en módulo 2
docs: actualizar guía de instalación para Linux
```

## 📝 Guías de Estilo {#style-guidelines}

### Para Lecciones (Markdown)

- Usa encabezados jerárquicos (`#`, `##`, `###`)
- Incluye bloques de código con sintaxis highlighting
- Añade ejemplos prácticos siempre que sea posible
- Mantén explicaciones claras y concisas
- Usa listas para enumerar conceptos

Ejemplo:
```markdown
## Variables en PowerShell

Las variables en PowerShell se declaran usando el prefijo `$`:

\`\`\`powershell
$nombre = "Juan"
$edad = 30
\`\`\`

### Características principales:
- Dinámicamente tipadas
- Case-insensitive
- Scope local, script o global
```

### Para Código PowerShell

- Sigue las [PowerShell Best Practices](https://poshcode.gitbook.io/powershell-practice-and-style/)
- Usa nombres descriptivos para variables y funciones
- Comenta código complejo
- Incluye ejemplos de uso
- Usa bloques de comentarios para documentación

Ejemplo:
```powershell
<#
.SYNOPSIS
    Obtiene información del sistema

.DESCRIPTION
    Recopila información detallada del sistema operativo,
    hardware y configuración de red

.PARAMETER ComputerName
    Nombre del equipo a consultar

.EXAMPLE
    Get-SystemInfo -ComputerName "SERVER01"
#>
function Get-SystemInfo {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory=$true)]
        [string]$ComputerName
    )
    
    # Implementación...
}
```

### Para Ejercicios

Cada ejercicio debe incluir:

1. **Encabezado con metadatos**
```powershell
<#
.SYNOPSIS
    Ejercicio X: Título descriptivo

.DESCRIPTION
    Descripción del ejercicio y qué se aprenderá

.LEVEL
    Principiante | Intermedio | Avanzado

.OBJECTIVES
    - Objetivo 1
    - Objetivo 2

.INSTRUCTIONS
    Instrucciones paso a paso

.HINTS
    Pistas opcionales
#>
```

2. **Sección de código para el estudiante**
```powershell
# TODO: Escribe tu código aquí
```

3. **Solución en carpeta separada** (`solutions/`)

## 🎯 Áreas que Necesitan Contribuciones

### Prioridad Alta
- [ ] Ejercicios adicionales para cada módulo
- [ ] Proyectos prácticos con casos de uso reales
- [ ] Traducciones a otros idiomas
- [ ] Videos tutoriales

### Prioridad Media
- [ ] Diagramas y visualizaciones
- [ ] Cheatsheets adicionales
- [ ] Tests automatizados
- [ ] Scripts de utilidad

### Prioridad Baja
- [ ] Mejoras de formato
- [ ] Optimización de ejemplos
- [ ] Contenido complementario

## ✅ Checklist para Pull Requests

Antes de enviar tu PR, verifica:

- [ ] El código funciona correctamente
- [ ] No hay errores de sintaxis en PowerShell
- [ ] La documentación está actualizada
- [ ] Los ejemplos son claros y funcionales
- [ ] Se siguieron las guías de estilo
- [ ] Los commits tienen mensajes descriptivos
- [ ] Se añadió tu nombre a CONTRIBUTORS.md (si aplica)

## 🔍 Proceso de Revisión

1. Un maintainer revisará tu PR
2. Pueden solicitar cambios o mejoras
3. Una vez aprobado, se hará merge
4. ¡Tu contribución será parte del curso!

## 📞 ¿Necesitas Ayuda?

Si tienes preguntas:

- 💬 Abre una [Discussion](https://github.com/xKaitt995/powershell-complete-course/discussions)
- 🐛 Crea un [Issue](https://github.com/xKaitt995/powershell-complete-course/issues)
- 📧 Envía un email: contacto@leandronarros.com

## 🙏 Agradecimientos

Gracias por contribuir a hacer este curso mejor para todos. Cada contribución, sin importar su tamaño, es valiosa.

---

**Happy Coding! 🚀**
