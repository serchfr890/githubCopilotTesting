Feature: Gestión de Inventario - API REST
  Como usuario de la API
  Quiero gestionar productos en el inventario
  Para mantener un control adecuado del stock

  Background:
    * url 'http://localhost:8080/api/api/inventario/productos'
    * header Content-Type = 'application/json'

  Scenario: Crear un producto exitosamente
    Given path '/products'
    And request { nombre: 'Laptop HP', descripcion: 'Laptop 15 pulgadas', precio: 599.99, cantidad: 50 }
    When method post
    Then status 201
    And match response.id != null
    And match response.nombre == 'Laptop HP'
    And match response.precio == 599.99

  Scenario: Intentar crear un producto con datos inválidos
    Given path '/products'
    And request { nombre: '', descripcion: 'Sin nombre', precio: -100, cantidad: 'abc' }
    When method post
    Then status 400
    And match response.error contains 'Datos inválidos'

  Scenario: Obtener un producto por su ID
    Given path '/products/1'
    When method get
    Then status 200
    And match response.id == 1
    And match response.nombre != null

  Scenario: Intentar obtener un producto con un ID inexistente
    Given path '/products/99999'
    When method get
    Then status 404
    And match response.error contains 'no encontrado'

  Scenario: Actualizar un producto existente
    Given path '/products/1'
    And request { nombre: 'Laptop HP', descripcion: 'Laptop 17 pulgadas', precio: 699.99, cantidad: 30 }
    When method put
    Then status 200
    And match response.cantidad == 30
    And match response.precio == 699.99

  Scenario: Eliminar un producto
    Given path '/products/1'
    When method delete
    Then status 204
    # Verificar que el producto fue eliminado
    Given path '/products/1'
    When method get
    Then status 404
