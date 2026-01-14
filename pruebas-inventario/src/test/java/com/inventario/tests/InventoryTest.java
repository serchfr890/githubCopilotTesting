package com.inventario.tests;

import io.restassured.RestAssured;
import org.junit.Before;
import org.junit.Test;

import static io.restassured.RestAssured.*;
import static org.hamcrest.Matchers.*;

public class InventoryTest {
    
    @Before
    public void setup() {
        RestAssured.baseURI = "http://localhost:8080/api";
        System.out.println("Iniciando pruebas de API de Inventario...");
    }

    @Test
    public void testCrearProductoExitosamente() {
        String requestBody = "{ \"nombre\": \"Laptop HP\", \"descripcion\": \"Laptop 15 pulgadas\", \"precio\": 599.99, \"cantidad\": 50 }";
        
        given()
            .contentType("application/json")
            .body(requestBody)
        .when()
            .post("/products")
        .then()
            .statusCode(201)
            .body("nombre", equalTo("Laptop HP"))
            .body("precio", equalTo(599.99f));
    }

    @Test
    public void testObtenerProductoPorId() {
        given()
            .contentType("application/json")
        .when()
            .get("/products/1")
        .then()
            .statusCode(200)
            .body("id", equalTo(1));
    }

    @Test
    public void testListarProductos() {
        given()
            .contentType("application/json")
        .when()
            .get("/products")
        .then()
            .statusCode(200)
            .body("size()", greaterThanOrEqualTo(0));
    }
}
