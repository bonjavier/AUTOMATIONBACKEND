# 🐾 PetStore API Automation Testing

## 📋 Descripción del Proyecto

Este proyecto implementa pruebas automatizadas para la API de PetStore utilizando **Karate Framework**. El proyecto está diseñado para validar el flujo completo de gestión de mascotas en una tienda virtual, desde la creación hasta la consulta por diferentes criterios.

## 🎯 Objetivos

- Automatizar las pruebas de la API REST de PetStore
- Validar el flujo completo de operaciones CRUD sobre mascotas
- Generar reportes detallados de las pruebas ejecutadas
- Proporcionar un framework reutilizable y mantenible

## 🛠️ Tecnologías y Herramientas

| Tecnología | Versión | Propósito |
|------------|---------|-----------|
| **Java** | 17 | Lenguaje base del proyecto |
| **Maven** | 3.11.0 | Gestión de dependencias y construcción |
| **Karate** | 1.5.0 | Framework de pruebas API |
| **JUnit 5** | - | Framework de testing |
| **JavaFaker** | 1.0.2 | Generación de datos aleatorios |
| **Cucumber Reporting** | 5.7.8 | Generación de reportes HTML |

## 📁 Estructura del Proyecto

```
AUTOMATIONBACKEND/
├── src/test/java/
│   ├── petstore/                    # Features de pruebas API
│   │   ├── postAddPet.feature       # ✅ Crear mascota
│   │   ├── getSearchIdPet.feature   # 🔍 Buscar por ID
│   │   ├── putUpdatePet.feature     # ✏️ Actualizar mascota
│   │   └── getSearchPet.feature     # 🔍 Buscar por status
│   ├── helpers/                     # Utilidades y datos
│   │   ├── DataGenerator.java       # Generador de datos aleatorios
│   │   └── BodyAddPet.json         # Template JSON para crear mascota
│   ├── RunnerTest.java            # Ejecutor principal de pruebas
│   └── karate-config.js            # Configuración global de Karate
├── pom.xml                         # Configuración Maven
├── .gitignore                      # Archivos ignorados por Git
└── README.md                       # Documentación del proyecto
```

## 🔗 Flujo de Conexión entre Features

Los features están diseñados para ejecutarse de forma secuencial, donde cada uno utiliza los datos del anterior:

### 1️⃣ **postAddPet.feature** (Punto de Inicio)
- **Función**: Crea una nueva mascota en la tienda
- **Datos de entrada**: Template JSON + datos aleatorios generados
- **Salida**: ID de la mascota creada
- **Variable compartida**: `petId`

### 2️⃣ **getSearchIdPet.feature** (Validación de Creación)
- **Función**: Busca la mascota recién creada por su ID
- **Entrada**: Utiliza `petId` del feature anterior
- **Conexión**: `call read('classpath:petstore/postAddPet.feature')`
- **Salida**: Datos completos de la mascota

### 3️⃣ **putUpdatePet.feature** (Modificación)
- **Función**: Actualiza nombre y status de la mascota
- **Entrada**: Utiliza los datos del feature anterior
- **Conexión**: `call read('classpath:petstore/getSearchIdPet.feature')`
- **Modificaciones**: `name = 'UpdateJduran'` y `status = 'sold'`
- **Variables compartidas**: `petDataId` y `petDataStatus`

### 4️⃣ **getSearchPet.feature** (Validación Final)
- **Función**: Busca mascotas por status para validar la actualización
- **Entrada**: Utiliza `petDataStatus` del feature anterior
- **Conexión**: `call read('classpath:petstore/putUpdatePet.feature')`
- **Validación**: Confirma que la mascota aparece con status "sold"

## ⚙️ Archivos de Configuración

### **karate-config.js**
```javascript
function fn() {
  var env = karate.env; // Obtiene el ambiente
  var config = {
    url: 'https://petstore.swagger.io' // URL base de la API
  };
  return config;
}
```

### **pom.xml**
- Gestiona todas las dependencias del proyecto
- Configura plugins de Maven para compilación y ejecución
- Define versiones específicas para compatibilidad

### **BodyAddPet.json**
Template JSON para crear mascotas con campos dinámicos que se reemplazan en tiempo de ejecución.

## 🏃‍♂️ RunnerTest.java - Ejecutor Principal

```java
public class RunnerTest {
    @Test
    protected void testParallel() {
        Results results = Runner.path("classpath:petstore/getSearchPet.feature")
                .outputCucumberJson(true)    // Genera JSON para reportes
                .tags("~@ignore")            // Excluye tests marcados como @ignore
                .karateEnv("dev")           // Establece ambiente de desarrollo
                .parallel(1);               // Ejecución secuencial
        
        generateReport(results.getReportDir()); // Genera reporte HTML
        assertTrue(results.getFailCount() == 0, results.getErrorMessages());
    }
}
```

**¿Por qué ejecuta solo `getSearchPet.feature`?**
- Este feature es el último en la cadena de dependencias
- Al ejecutarlo, automáticamente invoca todos los features anteriores
- Garantiza que se ejecute el flujo completo en el orden correcto

## 📊 Reportes

Los reportes se generan automáticamente en:
- **Ubicación**: `target/karate-reports/`
- **Formato**: HTML interactivo con detalles de cada prueba
- **Contenido**: Request/Response, tiempos, validaciones, screenshots de errores

## 🚀 Instalación y Ejecución

### Prerrequisitos
- ☕ Java 17 o superior
- 📦 Maven 3.6 o superior
- 🌐 Conexión a internet (para acceder a la API)

### Clonar el Repositorio
```bash
git clone https://github.com/bonjavier/AUTOMATIONBACKEND.git
cd AUTOMATIONBACKEND
```

### Comandos de Ejecución

#### Ejecutar todas las pruebas:
```bash
mvn test
```

#### Ejecutar con ambiente específico:
```bash
mvn test -Dkarate.env=dev
```

#### Limpiar y ejecutar:
```bash
mvn clean test
```

#### Solo compilar sin ejecutar:
```bash
mvn compile
```

#### Ver reporte después de la ejecución:
```bash
# El reporte se abre automáticamente en el navegador
# O navegar manualmente a: target/karate-reports/karate-summary.html
```

## 🔍 Entendiendo los Resultados

### Consola
- ✅ **Verde**: Pruebas exitosas
- ❌ **Rojo**: Pruebas fallidas
- ⏱️ **Tiempos**: Duración de cada feature y scenario

### Reporte HTML
- 📈 **Dashboard**: Resumen ejecutivo con métricas
- 📋 **Detalles**: Request/Response de cada llamada API
- 🐛 **Errores**: Stack traces y capturas de pantalla
- 📊 **Gráficos**: Distribución de resultados y tiempos

## 🤝 Para Desarrolladores

### Agregar nuevas pruebas:
1. Crear nuevo `.feature` en `src/test/java/petstore/`
2. Seguir la estructura de naming: `[verbo][Accion][Entidad].feature`
3. Actualizar `RunnerTest.java` si es necesario

### Modificar datos de prueba:
- Editar `BodyAddPet.json` para cambiar el template
- Modificar `DataGenerator.java` para nuevos tipos de datos aleatorios

## 📞 Soporte

Para dudas técnicas o problemas:
1. Revisar los logs en consola
2. Consultar el reporte HTML generado
3. Verificar la conectividad con la API de PetStore

---
<img width="1920" height="911" alt="image" src="https://github.com/user-attachments/assets/c8796b41-fcb1-4fd1-8597-4120441f95e3" />

*Proyecto desarrollado para automatización de pruebas API*
