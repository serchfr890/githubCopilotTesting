# Pruebas de API - Gestión de Inventario

Proyecto Maven configurado para ejecutar pruebas de API REST con **REST Assured**.

## Estructura del Proyecto

```
pruebas-inventario/
├── pom.xml                          # Configuración de Maven
├── ejecutar_pruebas.sh              # Script para ejecutar pruebas y generar reportes
├── src/
│   ├── test/
│   │   ├── java/
│   │   │   └── com/inventario/
│   │   │       ├── tests/
│   │   │       │   └── InventoryTest.java    # Tests unitarios
│   │   │       └── utils/
│   │   │           └── ApiTestUtils.java     # Utilidades
│   │   └── resources/
│   │       ├── karate-config.js              # Configuración (legacy)
│   │       └── logback.xml                   # Configuración de logging
└── README.md                        # Este archivo
```

## Requisitos

- Java 11 o superior
- Maven 3.6.0 o superior
- API REST ejecutándose en `http://localhost:8080` (opcional para ejecución de pruebas)

## Instalación

1. Clona o descarga el proyecto
2. Navega al directorio del proyecto:
   ```bash
   cd pruebas-inventario
   ```

3. Verifica que Maven esté instalado:
   ```bash
   mvn --version
   ```

## Ejecución de Pruebas

### Opción 1: Usar el script (Recomendado)

```bash
# Ejecutar pruebas sin limpiar
./ejecutar_pruebas.sh

# Ejecutar pruebas con limpieza completa
./ejecutar_pruebas.sh clean
```

El script automáticamente:
- Compila el proyecto
- Ejecuta todas las pruebas
- Genera reportes HTML y XML en `target/surefire-reports/`
- Muestra la ubicación de los reportes

### Opción 2: Usar Maven directamente

```bash
# Ejecutar todas las pruebas
mvn clean test

# Ejecutar solo una clase de prueba
mvn test -Dtest=InventoryTest

# Generar reporte HTML
mvn surefire-report:report
```

### Ejecutar pruebas en entorno específico
```bash
# Entorno desarrollo
mvn clean test -Dkarate.env=dev

# Entorno producción
mvn clean test -Dkarate.env=prod

# Entorno pruebas
mvn clean test -Dkarate.env=test
```

### Ejecutar una suite de pruebas específica
```bash
mvn clean test -Dtest=InventoryTest
```

### Ejecutar pruebas con más detalles
```bash
mvn clean test -Dkarate.options="--tags @focus"
```

## Estructura de Escenarios

El archivo `inventory.feature` contiene los siguientes escenarios:

1. ✅ **Crear un producto exitosamente** - POST /products
2. ✅ **Intentar crear un producto con datos inválidos** - POST /products (con validación)
3. ✅ **Obtener un producto por su ID** - GET /products/{id}
4. ✅ **Intentar obtener un producto con ID inexistente** - GET /products/{id} (404)
5. ✅ **Actualizar un producto existente** - PUT /products/{id}
6. ✅ **Eliminar un producto** - DELETE /products/{id}

## Configuración de Karate

El archivo `karate-config.js` proporciona:

- URLs base para diferentes entornos
- Timeouts de conexión y lectura
- Variables globales reutilizables

## Utilidades

La clase `ApiTestUtils` incluye métodos de validación:

- `isValidId()` - Valida IDs
- `isValidPrice()` - Valida precios
- `isValidQuantity()` - Valida cantidades
- `isValidProductName()` - Valida nombres de producto

## Dependencias Principales

- **Karate 1.4.1** - Framework de pruebas API
- **JUnit 4** - Framework de pruebas
- **Logback** - Logging

## Extensión del Proyecto

Para agregar más escenarios:

1. Agrega nuevos archivos `.feature` en `src/test/resources/com/inventario/tests/`
2. Crea nuevos Test Runners si es necesario
3. Ejecuta con `mvn clean test`

## Reportes

Los reportes de prueba se generan en:
```
target/surefire-reports/
```

## Troubleshooting

### Error: "Connection refused"
- Asegúrate de que la API REST está ejecutándose en `http://localhost:8080`

### Error: "No tests found"
- Verifica que los archivos `.feature` estén en `src/test/resources/`
- Asegúrate de que el Test Runner hereda de `Karate.class`

### Error de compilación Java
- Verifica que tienes Java 11 o superior: `java -version`

## Contacto y Soporte

Para reportar problemas o sugerencias, contacta al equipo de QA.

---

**Última actualización:** Enero 2026
