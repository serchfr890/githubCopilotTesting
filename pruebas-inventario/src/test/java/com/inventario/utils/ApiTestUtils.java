package com.inventario.utils;

/**
 * Clase de utilidades para pruebas de API
 */
public class ApiTestUtils {
    
    /**
     * Validar que el ID no sea nulo
     */
    public static boolean isValidId(Object id) {
        return id != null && !id.toString().isEmpty();
    }
    
    /**
     * Validar precio válido
     */
    public static boolean isValidPrice(double price) {
        return price > 0;
    }
    
    /**
     * Validar cantidad válida
     */
    public static boolean isValidQuantity(int quantity) {
        return quantity >= 0;
    }
    
    /**
     * Validar nombre de producto
     */
    public static boolean isValidProductName(String nombre) {
        return nombre != null && !nombre.trim().isEmpty() && nombre.length() <= 255;
    }
}
