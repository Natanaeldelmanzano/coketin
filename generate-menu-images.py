#!/usr/bin/env python3
"""
Script para generar imágenes PNG de las categorías de menú
Requiere: pip install Pillow
"""

from PIL import Image, ImageDraw, ImageFont
import os

# Crear carpeta si no existe
os.makedirs('images', exist_ok=True)

# Paleta de colores del café
VERDE_SALVIA = '#a8b8a8'
VERDE_PALIDO = '#d4e8d4'
CREMA = '#f5f1e8'
BEIGE_CALIDO = '#e8dcc8'
MARRON_CAFE = '#8b7355'
MARRON_OSCURO = '#5d4a3a'

def create_image(filename, bg_color, title, emoji, description):
    """Crear imagen de categoría de menú"""
    # Crear imagen
    img = Image.new('RGB', (400, 300), bg_color)
    draw = ImageDraw.Draw(img)
    
    # Dibujar título con emoji
    try:
        # Intentar usar fuente del sistema
        font_big = ImageFont.truetype("C:\\Windows\\Fonts\\calibrib.ttf", 60)
        font_small = ImageFont.truetype("C:\\Windows\\Fonts\\calibri.ttf", 20)
    except:
        # Usar fuente por defecto si no está disponible
        font_big = ImageFont.load_default()
        font_small = ImageFont.load_default()
    
    # Emoji grande
    draw.text((200, 50), emoji, fill=MARRON_CAFE, font=font_big, anchor="mm")
    
    # Título
    draw.text((200, 140), title, fill=MARRON_OSCURO, font=font_small, anchor="mm")
    
    # Descripción
    draw.text((200, 200), description, fill=MARRON_CAFE, font=font_small, anchor="mm")
    
    # Guardar
    img.save(f'images/{filename}')
    print(f'✓ {filename} creado')

# Crear imágenes
print("Generando imágenes de categorías de menú...\n")

create_image(
    'menu-desayunos.png',
    BEIGE_CALIDO,
    '☀️ DESAYUNOS',
    '☕',
    'Tostadas, churros & café premium'
)

create_image(
    'menu-pinchos.png',
    CREMA,
    '🥖 PINCHOS',
    '🥒',
    'Tortilla, jamón e ingredientes frescos'
)

create_image(
    'menu-colombiano.png',
    VERDE_PALIDO,
    '🇨🇴 COLOMBIANO',
    '🌮',
    'Arepas, empanadas & especialidades'
)

create_image(
    'menu-reposteria.png',
    BEIGE_CALIDO,
    '🍰 REPOSTERÍA',
    '🎂',
    'Tartas, bizcochos & postres caseros'
)

print("\n✅ Proceso completado")
print("Imágenes guardadas en: ./images/")
