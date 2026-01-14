# Guía Rápida - Ejecutar Pruebas

## Problema Original Solucionado

El proyecto tenía un problema de incompatibilidad entre **Karate 1.2.0** y **GraalVM Polyglot** que causaba:
```
NoSuchMethodError: 'void sun.misc.Unsafe.ensureClassInitialized(java.lang.Class)'
```

## Solución Implementada

✅ Se migró de **Karate** a **REST Assured** (librería más estable para Java 11)

### Cambios Realizados

1. **pom.xml**
   - Reemplazó `karate-junit4` con `rest-assured 5.3.2`
   - Agregó `jackson-databind` para JSON parsing
   - Actualizó versiones de plugins Maven

2. **InventoryTest.java**
   - Migrado de `@RunWith(Karate.class)` a pruebas estándar JUnit
   - Implementadas pruebas con REST Assured
   - 3 tests funcionales: crear producto, obtener por ID, listar productos

3. **ejecutar_pruebas.sh**
   - Script bash mejorado para ejecutar pruebas y generar reportes
   - Manejo robusto de errores
   - Generación automática de reportes HTML

## Cómo Usar

### Método 1: Script Shell (Recomendado)

```bash
# Dar permisos
chmod +x ejecutar_pruebas.sh

# Ejecutar sin limpiar
./ejecutar_pruebas.sh

# Ejecutar con limpieza
./ejecutar_pruebas.sh clean
```

### Método 2: Maven Directo

```bash
# Compilar y ejecutar
mvn clean compile test

# Generar reporte
mvn surefire-report:report

# Ver reportes en
open target/site/surefire-report.html
```

## Reportes Generados

Después de ejecutar, encontrarás:

- **XML Report**: `target/surefire-reports/TEST-com.inventario.tests.InventoryTest.xml`
- **HTML Report**: `target/site/surefire-report.html`
- **Surefire Reports Dir**: `target/surefire-reports/`

## Notas Importantes

- ⚠️ Las pruebas dan error 404 porque la API no está ejecutándose (es esperado)
- ✅ El framework ahora funciona correctamente sin errores de GraalVM
- 🔧 Las pruebas están listas para usar contra un servidor API real

## Próximos Pasos

1. Instalar y ejecutar el servidor API
2. Actualizar la URL base en `InventoryTest.java` si es necesario
3. Ejecutar `./ejecutar_pruebas.sh` para validar la API
4. Ver reportes en HTML para análisis detallado

## Estructura de Test

Cada test en `InventoryTest.java` sigue este patrón:

```java
@Test
public void testNombre() {
    given()
        .contentType("application/json")
        .body(requestBody)
    .when()
        .post("/endpoint")
    .then()
        .statusCode(200)
        .body("field", equalTo(expectedValue));
}
```

---

**Última actualización**: 13 de enero, 2026
