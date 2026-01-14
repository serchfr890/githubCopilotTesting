# Mejores Prácticas para Pruebas con Karate

## 1. Estructura de Escenarios

### ✅ Buena Práctica
```gherkin
Scenario: Crear un producto con datos válidos
  Given la API está disponible
  When envío una solicitud POST con datos válidos
  Then recibo un código 201
  And el producto se crea correctamente
```

### ❌ Mala Práctica
```gherkin
Scenario: Prueba
  # Nombre vago, sin descripción clara
```

## 2. Uso de Background

### ✅ Buena Práctica
```gherkin
Background:
  * url 'http://localhost:8080/api'
  * header Content-Type = 'application/json'
  * header Authorization = 'Bearer token'
```

Utiliza `Background` para setup común a todos los escenarios.

## 3. Validaciones de Respuesta

### ✅ Buena Práctica
```gherkin
Scenario: Validar estructura de respuesta
  Given path '/products/1'
  When method get
  Then status 200
  And match response.id == '#number'
  And match response.nombre == '#string'
  And match response.precio == '#number && > 0'
```

### ❌ Mala Práctica
```gherkin
# Solo validar código sin validar contenido
Then status 200
```

## 4. Manejo de Datos Dinámicos

### ✅ Buena Práctica
```gherkin
Scenario: Crear y validar producto
  Given path '/products'
  And request { nombre: 'Laptop', precio: 599.99, cantidad: 10 }
  When method post
  Then status 201
  * def productId = response.id
  
  Given path '/products/' + productId
  When method get
  Then status 200
  And match response.id == productId
```

## 5. Uso de Variables Globales

### ✅ Buena Práctica
En `karate-config.js`:
```javascript
var config = {
    baseUrl: 'http://localhost:8080/api',
    timeout: 5000
};
```

En feature file:
```gherkin
Given url baseUrl
Given path '/products'
```

## 6. Manejo de Errores

### ✅ Buena Práctica
```gherkin
Scenario: Validar manejo de errores
  Given path '/products/999999'
  When method get
  Then status 404
  And match response.error != null
  And match response.message contains 'no encontrado'
```

## 7. Reutilización de Código

### ✅ Buena Práctica
Crear archivos comunes en `src/test/resources/`:

`common.feature`:
```gherkin
Feature: Funciones comunes

  Scenario: Crear producto
    Given path '/products'
    And request <datos>
    When method post
    Then status 201
```

Utilizar en otros archivos:
```gherkin
* call read('common.feature')
```

## 8. Tags para Organización

### ✅ Buena Práctica
```gherkin
@smoke @create
Scenario: Crear producto válido
  ...

@regression @update
Scenario: Actualizar producto
  ...

@critical
Scenario: Eliminar producto
  ...
```

Ejecutar por tag:
```bash
mvn test -Dkarate.options="--tags @smoke"
mvn test -Dkarate.options="--tags @critical"
```

## 9. Aserciones Débiles vs Fuertes

### ✅ Fuerte (recomendado)
```gherkin
And match response.id == '#number'
And match response.precio == '#number && > 0'
```

### ⚠️ Débil (solo cuando sea necesario)
```gherkin
And match response.id == '#notnull'
```

## 10. Logging y Debugging

### ✅ Buena Práctica
```gherkin
* print 'Respuesta:', response
* print 'ID del producto:', response.id
* karate.log('Mensaje de debug')
```

## 11. Timeouts y Reintentos

### ✅ Buena Práctica
En `karate-config.js`:
```javascript
karate.configure('connectTimeout', 5000);
karate.configure('readTimeout', 10000);
karate.configure('retry', { count: 2, interval: 100 });
```

## 12. Organización de Archivos Feature

```
src/test/resources/
├── features/
│   ├── common/
│   │   └── headers.feature
│   ├── products/
│   │   ├── create.feature
│   │   ├── read.feature
│   │   ├── update.feature
│   │   └── delete.feature
│   └── admin/
│       └── reports.feature
└── karate-config.js
```

## 13. Convenciones de Nombres

### ✅ Buena Práctica
- Feature files: `inventory.feature`, `auth.feature`
- Test runners: `InventoryTest.java`, `AuthTest.java`
- Variables: `productId`, `validEmail`

### ❌ Mala Práctica
- Feature files: `test.feature`, `t.feature`
- Variables: `x`, `temp`, `dato`

## 14. Documentación

### ✅ Buena Práctica
```gherkin
Feature: Gestión de Inventario
  Como usuario de la API
  Quiero gestionar productos
  Para mantener control del stock

  Background:
    * url 'http://localhost:8080/api'
    # Headers para autenticación

  # Escenarios CRUD básicos
  @smoke
  Scenario: Crear producto exitosamente
    # Validar que se puede crear un producto con datos válidos
```

## 15. CI/CD Integration

### ✅ Buena Práctica en pom.xml
```xml
<plugin>
  <groupId>org.apache.maven.plugins</groupId>
  <artifactId>maven-surefire-plugin</artifactId>
  <configuration>
    <includes>
      <include>**/*Test.java</include>
    </includes>
  </configuration>
</plugin>
```

Ejecutar en CI/CD:
```bash
mvn clean verify -DskipITs=false
```

---

**Tip:** Mantén tus feature files legibles y enfocados. Un escenario = un comportamiento específico.
