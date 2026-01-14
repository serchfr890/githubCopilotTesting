Feature: Gestión de Inventario - Escenarios Avanzados
  Como analista de QA
  Quiero validar comportamientos complejos de la API
  Para garantizar calidad robusta del sistema

  Background:
    * url 'http://localhost:8080/api'
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'

  # Escenarios con validaciones de esquema
  Scenario: Obtener lista de todos los productos
    Given path '/products'
    When method get
    Then status 200
    And match response == '#[]'
    And match each response contains { id: '#number', nombre: '#string', precio: '#number', cantidad: '#number' }

  # Escenarios con manejo de errores
  Scenario: Validar error al intentar actualizar con datos nulos
    Given path '/products/1'
    And request { nombre: null, descripcion: 'Test', precio: 100, cantidad: 5 }
    When method put
    Then status 400
    And match response.error contains 'nombre'

  # Escenarios con búsqueda y filtrado
  Scenario: Buscar productos por nombre
    Given path '/products/search'
    And param q = 'Laptop'
    When method get
    Then status 200
    And match response == '#[]'
    * def results = response
    * match each results contains { nombre: '#string' }

  # Escenarios de concurrencia/límites
  Scenario: Validar límite de cantidad mínima
    Given path '/products/1'
    And request { nombre: 'Producto', descripcion: 'Test', precio: 50, cantidad: -5 }
    When method put
    Then status 400
    And match response.error contains 'cantidad'

  # Escenarios de autenticación (si aplica)
  Scenario: Validar solicitud sin headers requeridos
    Given path '/products'
    And header Content-Type = null
    When method get
    Then status 400

  # Escenarios de validación de tipos de datos
  Scenario: Validar que el precio sea un número decimal
    Given path '/products'
    And request { nombre: 'Test', descripcion: 'Test', precio: 'texto', cantidad: 10 }
    When method post
    Then status 400

  # Escenarios de estado y transiciones
  Scenario: Verificar que un producto eliminado no aparece en búsquedas
    * def productId = '99'
    * path '/products/' + productId
    * method delete
    * status 204
    * path '/products/search'
    * param id = productId
    * method get
    * status 200
    * match response == '#[]'
