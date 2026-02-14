# 🚀 PowerShell Complete Course
### From Zero to Hero - Domina PowerShell desde Fundamentos hasta Automatización Avanzada

[![PowerShell Version](https://img.shields.io/badge/PowerShell-7.4+-blue.svg)](https://github.com/PowerShell/PowerShell)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Course Progress](https://img.shields.io/badge/Course-In%20Development-yellow.svg)]()

> 📚 Un curso completo y práctico de PowerShell diseñado para llevarte desde los conceptos básicos hasta la automatización enterprise de nivel profesional.

[🎯 Comenzar Ahora](#getting-started) · [📖 Ver Módulos](#course-modules) · [💡 Proyectos](#projects) · [🤝 Contribuir](CONTRIBUTING.md)

---

## ✨ ¿Por Qué Este Curso?

- ✅ **18 Lecciones Estructuradas** - Progresión lógica y organizada
- ✅ **100+ Ejercicios Prácticos** - Aprende haciendo
- ✅ **6 Proyectos Reales** - Portfolio-ready projects
- ✅ **Contenido Avanzado** - AD, Exchange, SQL, Azure
- ✅ **Cheatsheets Incluidos** - Referencia rápida
- ✅ **Gratis y Open Source** - Aprende sin barreras

## 📚 Módulos del Curso

| # | Módulo | Lecciones | Ejercicios | Estado |
|---|--------|-----------|------------|--------|
| 1 | [Introducción a PowerShell](modules/module-01-introduction) | 3 | 10 | ✅ |
| 2 | [Variables y Tipos de Datos](modules/module-02-variables-datatypes) | 3 | 12 | ✅ |
| 3 | [Control de Flujo](modules/module-03-control-flow) | 3 | 15 | ✅ |
| 4 | [Funciones y Módulos](modules/module-04-functions-modules) | 3 | 12 | ✅ |
| 5 | [Sistema de Archivos](modules/module-05-files-system) | 3 | 10 | ✅ |
| 6 | [Remoting y Automatización](modules/module-06-remoting-automation) | 3 | 10 | ✅ |

**Total:** 18 lecciones | 69 ejercicios prácticos

## 🎓 Contenido Avanzado

Expande tus conocimientos con módulos especializados:

- **[Active Directory](advanced/active-directory)** - Gestión de usuarios, grupos y GPOs
- **[Exchange Server](advanced/exchange-server)** - Administración de buzones y servidores
- **[SQL Server](advanced/sql-server)** - Automatización de bases de datos
- **[Azure Automation](advanced/azure-automation)** - PowerShell en la nube
- **[System Center](advanced/system-center)** - Gestión de infraestructura

## 🚀 Getting Started

### Prerrequisitos

- PowerShell 7.0+ (recomendado) o Windows PowerShell 5.1+
- Windows, macOS o Linux
- Visual Studio Code (opcional pero recomendado)
- Git (para clonar el repositorio)

### Instalación Rápida

#### Windows
```powershell
# Usando winget (Windows 10+)
winget install Microsoft.PowerShell

# O usando Microsoft Store
# Buscar "PowerShell" en Microsoft Store
```

#### macOS
```bash
# Usando Homebrew
brew install powershell/tap/powershell

# Verificar instalación
pwsh --version
```

#### Linux (Ubuntu/Debian)
```bash
# Instalar PowerShell
sudo snap install powershell --classic

# O usando apt
sudo apt-get update
sudo apt-get install -y powershell
```

### Clonar y Configurar

```bash
# 1. Clonar el repositorio
git clone https://github.com/xKaitt995/powershell-complete-course.git
cd powershell-complete-course

# 2. Verificar tu instalación de PowerShell
./scripts/verify-installation.ps1

# 3. Configurar tu entorno (opcional)
./scripts/setup-environment.ps1
```

## 📖 Cómo Usar Este Curso

### Para Principiantes

1. **Lee el [Roadmap](docs/roadmap.md)** para entender el camino de aprendizaje
2. **Revisa los [Prerrequisitos](docs/prerequisites.md)** para asegurar que tienes todo lo necesario
3. **Comienza con el [Módulo 1](modules/module-01-introduction)** y avanza secuencialmente
4. **Completa todos los ejercicios** antes de pasar al siguiente módulo
5. **Haz el quiz** al final de cada módulo para evaluar tu comprensión

### Para Desarrolladores Experimentados

1. **Revisa el [Índice de Módulos](#course-modules)** y ve directamente a los temas que necesites
2. **Consulta los [Cheatsheets](cheatsheets)** para referencia rápida
3. **Prueba los [Proyectos](#projects)** para aplicar tus conocimientos
4. **Explora el [Contenido Avanzado](#advanced-content)** para temas específicos

### Estructura de Cada Módulo

Cada módulo sigue esta estructura consistente:

```
module-XX-name/
├── README.md              # Objetivos y descripción del módulo
├── lessons/              
│   ├── 01-topic.md       # Lecciones con teoría y ejemplos
│   ├── 02-topic.md       
│   └── 03-topic.md       
├── exercises/            
│   ├── exercise-01.ps1   # Ejercicios prácticos
│   ├── exercise-02.ps1   
│   └── solutions/        # Soluciones completas
└── quiz.md               # Evaluación del módulo
```

## 🛠️ Proyectos Incluidos

Aplica lo aprendido con proyectos del mundo real:

### Proyectos Básicos
- **[Proyecto 1: Sistema de Inventario](projects/project-01-system-inventory)** - Recopila información detallada de sistemas
- **[Proyecto 2: Automatización de Backups](projects/project-02-backup-automation)** - Sistema de backup automático y programado

### Proyectos Intermedios
- **[Proyecto 3: Provisioning de Usuarios](projects/project-03-user-provisioning)** - Creación masiva de cuentas de usuario
- **[Proyecto 4: Monitor de Servicios](projects/project-04-service-monitor)** - Sistema de monitoreo con alertas

### Proyectos Avanzados
- **[Proyecto 5: Generador de Reportes](projects/project-05-report-generator)** - Informes automatizados en HTML/PDF
- **[Proyecto 6: Sistema de Deploy](projects/project-06-deployment-system)** - Automatización de despliegues

Cada proyecto incluye:
- 📋 Especificaciones y requisitos
- 🚀 Código de inicio (starter code)
- ✅ Solución completa comentada
- 🎁 Desafíos bonus

## 📝 Cheatsheets

Acceso rápido a comandos y conceptos esenciales:

- [PowerShell Basics](cheatsheets/powershell-basics.md) - Cmdlets fundamentales
- [PowerShell Cmdlets](cheatsheets/powershell-cmdlets.md) - Referencia de comandos comunes
- [PowerShell Operators](cheatsheets/powershell-operators.md) - Operadores y sintaxis
- [Active Directory](cheatsheets/active-directory.md) - Comandos AD más usados
- [Exchange Server](cheatsheets/exchange-server.md) - Gestión de Exchange
- [SQL Server](cheatsheets/sql-server.md) - Automatización de SQL

## 🎯 Ruta de Aprendizaje Recomendada

```mermaid
graph TD
    A[Módulo 1: Introducción] --> B[Módulo 2: Variables]
    B --> C[Módulo 3: Control de Flujo]
    C --> D[Módulo 4: Funciones]
    D --> E[Módulo 5: Archivos]
    E --> F[Módulo 6: Remoting]
    F --> G{¿Qué especialización?}
    G -->|Admin IT| H[Active Directory]
    G -->|Exchange Admin| I[Exchange Server]
    G -->|DBA| J[SQL Server]
    G -->|Cloud| K[Azure Automation]
    G -->|DevOps| L[System Center]
    H --> M[Proyectos Finales]
    I --> M
    J --> M
    K --> M
    L --> M
    
    style A fill:#4CAF50
    style B fill:#4CAF50
    style C fill:#4CAF50
    style D fill:#4CAF50
    style E fill:#4CAF50
    style F fill:#4CAF50
    style M fill:#FF9800
```

## 🎓 Evaluaciones

- **Quizzes por Módulo** - 10-15 preguntas de opción múltiple
- **Examen de Medio Curso** - Cubre módulos 1-3
- **Proyecto Final** - Aplicación completa que integra todos los conceptos
- **Certificado de Finalización** - Al completar todos los módulos y proyectos

## 🤝 Contribuir

¡Las contribuciones son bienvenidas! Este es un proyecto open source y cualquier mejora es apreciada.

**Formas de contribuir:**
- 🐛 Reportar errores o problemas
- 💡 Sugerir nuevas lecciones o ejercicios
- 📝 Mejorar la documentación
- ✨ Añadir nuevos proyectos o ejemplos
- 🌍 Traducir contenido

Lee nuestra [Guía de Contribución](CONTRIBUTING.md) para más detalles.

## 📜 Licencia

Este proyecto está bajo la licencia MIT. Ver [LICENSE](LICENSE) para más detalles.

Eres libre de:
- ✅ Usar este material para aprender
- ✅ Compartir con otros
- ✅ Modificar y adaptar el contenido
- ✅ Usar en proyectos comerciales

Siempre que incluyas atribución al autor original.

## 👤 Autor

**Leandro Narros Mejías**

- 🌐 Portfolio: [leandronarros.com](https://leandronarros.com)
- 💼 LinkedIn: [linkedin.com/in/leandro-narros](https://linkedin.com/in/leandro-narros)
- 🐙 GitHub: [@xKaitt995](https://github.com/xKaitt995)
- 📧 Email: contacto@leandronarros.com

## 🙏 Agradecimientos

- Microsoft PowerShell Team por crear esta increíble herramienta
- La comunidad PowerShell por compartir conocimiento
- Todos los contribuidores que ayudan a mejorar este curso

## 📊 Estadísticas del Curso

- **Última actualización:** Febrero 2026
- **Versión del curso:** 1.0.0
- **Tiempo estimado:** 40-60 horas
- **Nivel:** Principiante a Avanzado
- **Idioma:** Español

## ⭐ Show Your Support

Si este curso te ha ayudado en tu aprendizaje de PowerShell, ¡considera darle una ⭐!

[![GitHub stars](https://img.shields.io/github/stars/xKaitt995/powershell-complete-course?style=social)](https://github.com/xKaitt995/powershell-complete-course)

---

## 🔗 Enlaces Útiles

- [Documentación Oficial de PowerShell](https://docs.microsoft.com/powershell)
- [PowerShell Gallery](https://www.powershellgallery.com/)
- [Learn PowerShell](https://learn.microsoft.com/en-us/powershell/)
- [PowerShell Community](https://devblogs.microsoft.com/powershell/)

---

**Made with ❤️ by Leandro Narros | 2026**
