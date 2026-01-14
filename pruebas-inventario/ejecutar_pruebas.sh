#!/bin/bash
# Script para ejecutar todas las pruebas de API REST y generar reportes HTML
# Uso: ./ejecutar_pruebas.sh [opción]
# Ejemplos: ./ejecutar_pruebas.sh       (ejecuta y genera reporte)
#           ./ejecutar_pruebas.sh clean  (limpia y ejecuta)

set -e  # Salir si hay algún error

echo "=========================================="
echo "Ejecutando Pruebas de API - Inventario"
echo "=========================================="
echo ""

# Validar que estamos en el directorio correcto
if [ ! -f "pom.xml" ]; then
    echo "❌ Error: pom.xml no encontrado"
    echo "Asegúrate de ejecutar este script desde la raíz del proyecto"
    exit 1
fi

# Procesar argumentos
CLEAN_BUILD=${1:-""}

if [ "$CLEAN_BUILD" = "clean" ]; then
    echo "🧹 Limpiando proyecto anterior..."
    mvn clean -q
else
    echo "ℹ️  Compilando proyecto (sin limpiar)..."
fi

# Compilar
echo "🔨 Compilando..."
mvn compile -q

# Ejecutar las pruebas
echo "🧪 Ejecutando pruebas unitarias..."
mvn test -DfailIfNoTests=false || TEST_RESULT=$?

# Mostrar resultado
if [ -z "$TEST_RESULT" ] || [ $TEST_RESULT -eq 0 ]; then
    echo ""
    echo "✅ Pruebas ejecutadas exitosamente"
else
    echo ""
    echo "⚠️  Se completó la ejecución (algunas pruebas pueden haber fallado)"
fi

# Generar reportes
echo ""
echo "📊 Generando reportes..."
mvn surefire-report:report -q 2>/dev/null || true

# Información de resultados
echo ""
echo "=========================================="
echo "✨ Resultados y Reportes"
echo "=========================================="
echo ""
echo "📁 Reportes disponibles en:"
echo "   📄 target/surefire-reports/   (XML reports)"
echo "   🌐 target/site/surefire-report.html (HTML report)"
echo ""
echo "📋 Resumen de pruebas:"
find target/surefire-reports -name "*.xml" -type f -exec basename {} \; 2>/dev/null | head -5 || echo "   (No reports generated yet)"
echo ""
echo "💡 Para visualizar el reporte HTML:"
if command -v open &> /dev/null; then
    echo "   open target/site/surefire-report.html"
elif command -v xdg-open &> /dev/null; then
    echo "   xdg-open target/site/surefire-report.html"
else
    echo "   Abre target/site/surefire-report.html en tu navegador"
fi
echo ""