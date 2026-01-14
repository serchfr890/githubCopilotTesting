#!/bin/bash

# Script de comandos útiles para pruebas de Karate
# Copia estos comandos en tu terminal

echo "Comandos útiles para pruebas de API con Karate"
echo "=============================================="
echo ""

echo "1. Ejecutar todas las pruebas:"
echo "   mvn clean test"
echo ""

echo "2. Ejecutar pruebas en modo verboso:"
echo "   mvn clean test -X"
echo ""

echo "3. Ejecutar pruebas para entorno específico:"
echo "   mvn clean test -Dkarate.env=dev"
echo "   mvn clean test -Dkarate.env=prod"
echo "   mvn clean test -Dkarate.env=test"
echo ""

echo "4. Ejecutar un test específico:"
echo "   mvn clean test -Dtest=InventoryTest"
echo ""

echo "5. Ejecutar un escenario específico (con @tag):"
echo "   mvn clean test -Dkarate.options='--tags @create-product'"
echo ""

echo "6. Ver ayuda de Maven:"
echo "   mvn help:describe -Dplugin=org.apache.maven.plugins:maven-surefire-plugin"
echo ""

echo "7. Limpiar el proyecto:"
echo "   mvn clean"
echo ""

echo "8. Compilar sin ejecutar pruebas:"
echo "   mvn clean compile"
echo ""

echo "9. Ver dependencias del proyecto:"
echo "   mvn dependency:tree"
echo ""

echo "10. Generar reportes de prueba:"
echo "    mvn clean test surefire-report:report"
echo "    # Los reportes estarán en: target/site/surefire-report.html"
echo ""
