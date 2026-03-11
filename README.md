# ☕ Café Coketin - Página Web Oficial

## Descripción
Página web profesional y acogedora para **Café Coketin**, una cafetería ubicada en **C. Foncalada, 12, Oviedo**. 

Fusionamos la tradición asturiana de más de 50 años con la calidez y autenticidad de la cultura colombiana, ofreciendo un espacio donde se sirve café 100% Arábica, recetas tradicionales asturianas y especialidades latinoamericanas.

**Lema:** *"El sabor de siempre, con el corazón de Colombia"* ❤️

---

## 🎨 Característica de Diseño

### Paleta de Colores
- **Verde Salvia** (`#a8b8a8`) - Color principal corporativo
- **Verde Pálido** (`#d4e8d4`) - Fondos y elementos secundarios
- **Crema** (`#f5f1e8`) - Base luminosa y acogedora
- **Beige Cálido** (`#e8dcc8`) - Elemento de transición
- **Marrón Café** (`#8b7355`) - Acentos y énfasis
- **Marrón Oscuro** (`#5d4a3a`) - Elementos de mayor peso visual

### Tipografía
- **Merriweather** (Serif) - Títulos y elementos decorativos (tradición, artesanía)
- **Lato** (Sans-serif) - Cuerpos de texto (claridad, legibilidad)

### Tono y Estilo
✨ Moderno pero sumamente acogedor  
🤍 Cálido y amigable  
🏡 Invita al usuario a sentirse como en casa

---

## 📱 Estructura de la Página

### 1. **Header (Cabecera Pegajosa)**
- Logotipo de Café Coketin
- Menú de navegación sticky (fijo al scroll)
- Menú hamburguesa responsivo en móvil

### 2. **Sección Hero**
- Imagen/gradiente a pantalla completa
- Mensaje de bienvenida: *"El sabor de siempre, con el corazón de Colombia"*
- Subtítulo descriptivo
- Botón CTA (Call To Action) hacia menú

### 3. **Sobre Nosotros**
- Narrativa del local desde 1968
- Historia de la propietaria colombiana
- 3 tarjetas de valores clave:
  - 🌍 Café de Origen 100% Arábica
  - 🏛️ Tradición Viva
  - ❤️ Hecho con Cariño

### 4. **Menú Interactivo**
Pestañas con categorías:
- ☀️ **Desayunos** - Tostadas, churros, café premium
- 🥖 **Pinchos Tradicionales** - Tortilla, sándwiches, jamón ibérico
- 🇨🇴 **Rincón Colombiano** - Arepas, empanadas, bandeja paisa
- 🍰 **Repostería Casera** - Tartas, bizcochos, pasteles

Cada item incluye:
- Nombre del plato
- Descripción
- Precio

### 5. **Galería Dinámica**
- Grid responsive tipo Instagram
- Imágenes que destacan:
  - Cuña de tortilla de patata
  - Vitrina de sándwiches
  - Arepas de huevo
  - Atmósfera de la barra
  - Tarta de frutas espectacular
  - Detalles del ambiente

### 6. **Contacto y Ubicación**
- **Formulario de contacto** limpio y responsivo
- **Información de contacto:**
  - Ubicación exacta
  - Teléfono (clickeable)
  - Horario de apertura
- **Mapa Google Maps** integrado
- **Enlaces a redes sociales:**
  - Instagram
  - Facebook
  - TikTok

### 7. **Footer**
- Breve descripción del local
- Enlaces rápidos
- Información de contacto
- Copyright con toque personal

### 8. **Botones Flotantes**
- WhatsApp (verde)
- Llamada telefónica (color café)
- Siempre visibles pero flotantes

---

## 🚀 Características Implementadas

✅ **Diseño Responsivo** - Optimizado para móvil, tablet y desktop  
✅ **Header Sticky** - Menú siempre accesible  
✅ **Menú Hamburguesa** - Para dispositivos pequeños  
✅ **Sistema de Pestañas** - Menú interactivo  
✅ **Efectos Hover Sutiles** - Transiciones suaves  
✅ **Animaciones al Scroll** - Elementos aparecen dinámicamente  
✅ **Formulario Funcional** - Con validación básica  
✅ **Mapa Integrado** - Ubicación visible  
✅ **Botones Flotantes** - Contacto rápido  
✅ **Optimización SEO Básica** - Meta tags y estructura semántica  

---

## 📂 Estructura de Archivos

```
Coketin/
├── index.html           # Página principal
├── css/
│   └── styles.css      # Estilos principales (variables, paleta, temas)
├── js/
│   └── script.js       # Funcionalidades JavaScript
├── images/             # Carpeta para imágenes (vacía, lista para poblar)
└── README.md           # Este archivo
```

---

## 🎯 Próximos Pasos recomendados

### 1. **Agregar Imágenes Reales**
Sustituir gradientes en galería por fotografías profesionales del local:
- Foto de portada (hero section)
- Fotos de platos principales
- Fotos del ambiente
- Fotos del personal

### 2. **Integrar Backend**
- Crear endpoint para recibir emails del formulario
- Usar servicio como **EmailJS**, **Formspree** o backend propio
- Implementar confirmación por email

### 3. **Mejorar SEO**
- Agregar Schema.org markup
- Crear sitemap.xml
- Implementar Open Graph para redes sociales

### 4. **Agregar Funcionalidades Avanzadas**
- **Galería con lightbox** (ej: Lightbox2)
- **Reservas online** (integración con calendarios)
- **Menú en PDF** descargable
- **Blog** para reviews y noticias
- **Integración con maps** para directions
- **Analytics** (Google Analytics)

### 5. **Optimizaciones de Performance**
- Comprimir imágenes
- Lazy loading de imágenes
- Minificar CSS y JS
- Implementar caché

### 6. **Redes Sociales y Marketing**
- Alimentar Instagram Reels con contenido del café
- Crear TikTok con recetas y behind-the-scenes
- Integrar feed de Instagram en página
- WhatsApp Business

---

## 🛠️ Cómo Usar

### Localización
Ubicación real del local (para Google Maps):
- **Latitud:** 43.361389
- **Longitud:** -5.635883
- **Dirección:** C. Foncalada, 12, 33003 Oviedo, Asturias, España

### Personalización

#### Cambiar Colores
Editar variables CSS en `css/styles.css`:
```css
:root {
    --verde-salvia: #a8b8a8;
    --marron-cafe: #8b7355;
    /* ... más colores */
}
```

#### Cambiar Textos
Editar directamente en `index.html`:
- Nombres de platos
- Descripciones
- Información de contacto

#### Agregar Nuevos Items de Menú
Copiar estructura existente en tab-content:
```html
<div class="menu-item">
    <h4>Nombre del Plato</h4>
    <p class="description">Descripción deliciosa</p>
    <span class="price">X€</span>
</div>
```

---

## 📞 Información de Contacto (Edit These!)

**Teléfono:** +34 985 000 000 (⭐ Actualizar con número real)  
**Email:** info@cafecoketin.com (⭐ Crear cuenta)  
**Instagram:** @CafeCoketin (⭐ Crear y actualizar)  
**Facebook:** Café Coketin (⭐ Crear página)  
**TikTok:** @CafeCoketin (⭐ Crear canal)  

---

## 🎓 Inspiración y Referencias

- **Paleta de Colores:** Inspirada en los tonos naturales del café, plantas y la acojedora decoración del local
- **Tipografía:** Combinación elegante entre tradición (Merriweather) y modernidad (Lato)
- **Estructura:** Hospital-proven UX patterns para cafeterías y restaurantes
- **Filosofía:** "Tech-forward, but human-centered"

---

## 📄 Licencia

© 2026 Café Coketin. Todos los derechos reservados.  
Diseño y desarrollo excelso. Hecho con ☕ y ❤️ en Oviedo.

---

**Última actualización:** 12 de marzo de 2026  
**Versión:** 1.0.0

