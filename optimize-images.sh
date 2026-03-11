#!/bin/bash
# Script de Optimización de Imágenes - Café Coketin
# Este script optimiza las imágenes PNG para web sin perder calidad

# Colores para output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== OPTIMIZACIÓN DE IMÁGENES CAFÉ COKETIN ===${NC}\n"

# Verificar si ImageMagick está instalado
if ! command -v convert &> /dev/null; then
    echo -e "${YELLOW}⚠️  ImageMagick no está instalado${NC}"
    echo "Instalar: sudo apt-get install imagemagick"
    exit 1
fi

# Verificar si optipng está instalado (para PNG)
if ! command -v optipng &> /dev/null; then
    echo -e "${YELLOW}⚠️  optipng no está instalado${NC}"
    echo "Instalar: sudo apt-get install optipng"
fi

# Directorio de imágenes
IMAGES_DIR="./images"
OUTPUT_DIR="./images/optimized"

# Crear directorio de output si no existe
mkdir -p "$OUTPUT_DIR"

echo -e "${BLUE}Procesando imágenes en: $IMAGES_DIR${NC}\n"

# Contar imágenes
total=$(find "$IMAGES_DIR" -maxdepth 1 -name "*.png" | wc -l)
processed=0

# Procesar cada PNG
for img in "$IMAGES_DIR"/*.png; do
    if [ -f "$img" ]; then
        filename=$(basename "$img")
        processed=$((processed + 1))
        
        # Tamaño original
        original_size=$(du -h "$img" | cut -f1)
        
        echo -e "${BLUE}[$processed/$total]${NC} Optimizando: $filename"
        echo "   Tamaño original: $original_size"
        
        # Optimizar PNG (sin perder calidad)
        convert "$img" -strip -interlace Plane -quality 85 \
                "$OUTPUT_DIR/${filename%.png}-optimized.png"
        
        # Comprimir aún más con optipng
        if command -v optipng &> /dev/null; then
            optipng -o2 "$OUTPUT_DIR/${filename%.png}-optimized.png" 2>/dev/null
        fi
        
        # Tamaño optimizado
        optimized_size=$(du -h "$OUTPUT_DIR/${filename%.png}-optimized.png" | cut -f1)
        
        echo -e "   Tamaño optimizado: ${GREEN}$optimized_size${NC}\n"
    fi
done

# Crear WebP versions (mejor compresión)
echo -e "${YELLOW}Creando versiones WebP (si cwebp está disponible)...${NC}\n"

if command -v cwebp &> /dev/null; then
    webp_count=0
    for img in "$IMAGES_DIR"/*.png; do
        if [ -f "$img" ]; then
            filename=$(basename "$img")
            webp_file="$OUTPUT_DIR/${filename%.png}.webp"
            
            echo -e "${BLUE}Convirtiendo a WebP:${NC} $filename"
            cwebp -q 85 "$img" -o "$webp_file"
            
            webp_size=$(du -h "$webp_file" | cut -f1)
            echo -e "   Tamaño WebP: ${GREEN}$webp_size${NC}\n"
            webp_count=$((webp_count + 1))
        fi
    done
    echo -e "${GREEN}✓ Creados $webp_count archivos WebP${NC}\n"
else
    echo -e "${YELLOW}cwebp no instalado. Instalar: sudo apt-get install webp${NC}\n"
fi

echo -e "${GREEN}=== OPTIMIZACIÓN COMPLETADA ===${NC}"
echo -e "Imágenes procesadas: $processed"
echo -e "Ubicación: $OUTPUT_DIR"
echo -e "\n${YELLOW}Próximo paso:${NC} Copiar archivos de $OUTPUT_DIR/optimized a $IMAGES_DIR"

# Generar reporte
REPORT_FILE="IMAGE-OPTIMIZATION-REPORT.txt"
cat > "$REPORT_FILE" << EOF
# REPORTE DE OPTIMIZACIÓN DE IMÁGENES
Fecha: $(date)

## Resumen
Total imágenes procesadas: $processed
Ubicación original: $IMAGES_DIR
Ubicación optimizada: $OUTPUT_DIR

## Imágenes Procesadas
EOF

for img in "$IMAGES_DIR"/*.png; do
    if [ -f "$img" ]; then
        filename=$(basename "$img")
        original=$(du -h "$img" | cut -f1)
        echo "- $filename: $original" >> "$REPORT_FILE"
    fi
done

echo -e "\n${GREEN}Reporte guardado en: $REPORT_FILE${NC}"
