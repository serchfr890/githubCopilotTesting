Feature: API de Gestión de Inventario

  Background:
    * def baseUrl = 'http://localhost:8080/api'
    * def productPayload = { name: 'Producto Test', quantity: 10, price: 99.99 }
    * def updatePayload = { name: 'Producto Actualizado', quantity: 20, price: 149.99 }

  Scenario: Obtener lista de productos
    Given url baseUrl + '/products'
    And header Content-Type = 'application/json'
    When method get
    Then status 200
    * print 'Lista de productos obtenida correctamente'
    * assert response.length >= 0

  Scenario: Crear un nuevo producto
    Given url baseUrl + '/products'
    And header Content-Type = 'application/json'
    And request productPayload
    When method post
    Then status 201
    * print 'Producto creado con ID: ' + response.id
    And match response.id == '#number'
    And match response.name == 'Producto Test'
    And match response.quantity == 10
    And match response.price == 99.99
    * def productId = response.id

  Scenario: Obtener producto por ID
    Given url baseUrl + '/products/1'
    And header Content-Type = 'application/json'
    When method get
    Then status 200
    * print 'Producto obtenido: ' + response.name
    And match response.id == 1
    And match response.name == '#string'
    And match response.quantity == '#number'
    And match response.price == '#number'

  Scenario: Actualizar producto
    Given url baseUrl + '/products/1'
    And header Content-Type = 'application/json'
    And request updatePayload
    When method put
    Then status 200
    * print 'Producto actualizado correctamente'
    And match response.name == 'Producto Actualizado'
    And match response.quantity == 20
    And match response.price == 149.99

Scenario: Eliminar producto
    Given url baseUrl + '/products/1'
    And header Content-Type = 'application/json'
    When method delete
    Then status 204
    * print 'Producto eliminado correctamente'

Scenario: Validar esquema de producto
    Given url baseUrl + '/products/1'
    And header Content-Type = 'application/json'
    When method get
    Then status 200
    And match response == { id: '#number', name: '#string', quantity: '#number', price: '#number' }
    * print 'Esquema de producto validado correctamente'
