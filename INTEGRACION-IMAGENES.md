# 📸 Guía de Integración de Imágenes - Café Coketin

## ✅ Imágenes Integradas Actualmente

### 1. **Hero Section** (Portada Principal)
**Archivo:** `images/(1).png`  
**Uso:** Background de pantalla completa con overlay oscuro  
**Descripción:** Propietaria mostrando la espectacular tarta de frutas frescas  
**Impacto:** Inmediatamente captura la atención y transmite calidez y profesionalismo  
**Resolución:** ~2600x2075px (Excelente para HD)

---

### 2. **Sección Sobre Nosotros - Imagen Lateral**
**Archivo:** `images/(4).png`  
**Uso:** Imagen en grid junto al texto narrativo  
**Descripción:** Propietaria sonriendo con café en mano, mostrando la calidez colombiana  
**Impacto:** Humaniza el local y crea conexión emocional  
**Resolución:** ~2659x2660px (Cuadrada, perfecta para diseño)

---

### 3. **Galería - Slide 1**
**Archivo:** `images/(1).png`  
**Reuso:** Hero + Galería (mismo archivo utilizado estratégicamente)  
**Descripción:** Tarta de Frutas Espectacular  
**Display:** Con overlay oscuro y título en la parte inferior

---

### 4. **Galería - Slide 2**
**Archivo:** `images/(2).png`  
**Uso:** Grid gallery con overlay  
**Descripción:** Promoción de tartas y café - vista completa de vitrinas  
**Impacto:** Muestra la variedad y abundancia de productos  
**Resolución:** ~6294x6294px (Alta calidad)

---

### 5. **Galería - Slide 3**
**Archivo:** `images/(3).png`  
**Uso:** Grid gallery con overlay  
**Descripción:** Café con fachada del negocio - "Tu rincón acogedor en Oviedo"  
**Impacto:** Identifica claramente la ubicación y ambiente del local  
**Resolución:** ~2076x2076px

---

### 6. **Galería - Slides 4-6** (Gradientes + Placeholders)
Espacios para futuras imágenes reales de:
- Arepas de Huevo
- Especialidades Colombianas
- Ambiente Cálido

---

## 🎨 Cambios en HTML y CSS

### HTML Modificado
```html
<!-- Hero Section -->
<div class="hero-background" style="background: linear-gradient(...), url('images/(1).png') center/cover no-repeat;"></div>

<!-- About Section -->
<div class="about-image">
    <img src="images/(4).png" alt="..." />
</div>

<!-- Gallery -->
<div class="gallery-item gallery-image" style="background: url('images/(1).png') center/cover no-repeat;">
    <div class="gallery-overlay"><span>🥒 Tarta de Frutas Espectacular</span></div>
</div>
```

### CSS Agregado
```css
.about-image {
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
}

.about-image img {
    width: 100%;
    height: auto;
    display: block;
}

.gallery-image {
    display: flex !important;
    align-items: flex-end;
    justify-content: center;
}

.gallery-overlay {
    position: absolute;
    bottom: 0;
    background: linear-gradient(180deg, transparent, rgba(0, 0, 0, 0.8));
    padding: var(--spacing-lg);
    z-index: 5;
    color: white;
    font-weight: bold;
    transition: var(--transition);
}
```

---

## 🚀 Próximas Mejoras de Imagen

### Fase 1: Optimización Inmediata
```
1. ✅ Imágenes integradas en HTML/CSS
2. ⏳ Crear versiones optimizadas:
   - En formato WebP para navegadores modernos
   - Comprimidas sin perder calidad (máximo 500KB por imagen)
   - Con srcset para responsividad
3. ⏳ Lazy loading en galería
```

### Fase 2: Imágenes Complementarias
```
Fotografías adicionales para:
□ Desayunos variados (tortilla, churros, tostadas)
□ Pinchos tradicionales (jamón, queso, atún)
□ Arepas colombianas en detalle
□ Ambiente interior del café
□ Equipo/personal del café
□ Detalles de decoración
□ Cierres/decoración de la fachada
```

### Fase 3: Dynamic Content
```
□ Integrar carousel/slider con Swiper.js
□ Lightbox para galería (Lightbox2)
□ Instagram Feed integrado
□ User-generated content (fotos de clientes)
```

---

## 📐 Especificaciones Técnicas

### Resoluciones Utilizadas
| Imagen | Tamaño Original | Uso | Breakpoint |
|--------|-----------------|-----|-----------|
| (1).png | 2600x2075 | Hero + Galería | Desktop: 1920px |
| (2).png | 6294x6294 | Galería | Mobile: 400px |
| (3).png | 2076x2076 | Galería | Tablet: 768px |
| (4).png | 2659x2660 | About | All |

### Optimización de Imágenes (Recomendada)
```
Formato: WebP (+ JPEG fallback)
Compresión: 80% de calidad
Tamaño máximo: 500KB por imagen

Herramientas sugeridas:
- TinyPNG (online)
- ImageOptim (macOS)
- PNGQuant (CLI)
- FFmpeg para conversión WebP
```

---

## 🔧 Implementación: Lazy Loading

### Agregar a Gallery Items
```html
<img src="images/(2).png" loading="lazy" alt="Descripción">
```

### O con biblioteca Intersection Observer
```javascript
const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            const img = entry.target;
            img.src = img.dataset.src;
            img.classList.add('loaded');
        }
    });
});

document.querySelectorAll('[data-src]').forEach(img => observer.observe(img));
```

---

## 🎯 Guía de Reemplazo de Imágenes

Para reemplazar cualquier imagen actual:

1. **Prepara la nueva imagen:**
   - Comprime a máximo 500KB
   - Formato recomendado: PNG para transparencia, JPEG para fotos
   - Resolución: 1920×1440 mínimo (para escalado)

2. **Renombra con patrón claro:**
   ```
   hero-[descripcion].png
   about-[descripcion].png
   gallery-[descripcion].png
   menu-[item]-[version].png
   ```

3. **Actualiza en HTML:**
   - Cambia `src="images/(X).png"`
   - Actualiza el `alt` text apropiadamente
   - Mantén dimensiones proporcionales

4. **Verifica responsividad:**
   - Test en móvil (375px)
   - Test en tablet (768px)
   - Test en desktop (1920px)

---

## 📊 Estadísticas Actuales

```
Total de imágenes integradas: 3 archivos únicos
Uso en pantalla:
  ✓ Hero Section
  ✓ About Section
  ✓ Gallery Section (3 de 6 slots)
  
Imágenes PNG: 5 archivos
Tamaño total: ~16.2 MB
Tamaño optimizado (estimado): ~2.5 MB (80% compresionado)

Captura de velocidad de página:
  Sin optimizar: ~3-4s
  Optimizado: ~1.5-2s (estimado)
```

---

## 💡 Consejos de Fotografía para Futuras Imágenes

### Para Menú/Platos
- 📷 Fotografía de producto: 
  - Luz natural o soft box
  - Ángulo 45° o top-down
  - Fondo blanco o complementario (madera)
  - Por lo menos 2000x2000px

### Para Ambiente
- 📷 Interior del café:
  - Gran angular sin distorsión
  - Capturar luz natural + artificial
  - Mostrar detalles decorativos
  - Clientes reales si es posible

### Para Promoción
- 📷 Propietaria/Personal:
  - Naturaleza, no posados
  - Sonrisas genuinas
  - En contexto del café
  - Con productos/menú visible

---

## 🔄 Modo de Replicación (Para Diseñador Gráfico)

Si necesitas crear versiones mejoradas de las imágenes:

### Plantilla de Estilo Coketin
```
Paleta:
- Fondos: #d4e8d4 (verde pálido) o #f5f1e8 (crema)
- Texto: #5d4a3a (marrón oscuro)
- Acentos: #a8b8a8 (verde salvia)

Bordes:
- Border-radius: 12px establecido
- Shadow: 0 8px 24px rgba(0,0,0,0.2)
- Overlay oscuro en imágenes tipo hero

Tipografía superpuesta:
- Serif: Merriweather
- Sans: Lato
- Contraste blanco sobre oscuro
```

---

## ✨ Resultado Visual Esperado

**Antes (Gradientes):**
- ❌ Genérico
- ❌ Sin identidad
- ❌ Impersonal

**Ahora (Con Imágenes Reales):**
- ✅ Auténtico
- ✅ Humanizado
- ✅ Transmite calidez y profesionalismo
- ✅ Muestra clara diferencia Asturiano + Colombiano
- ✅ Inspira confianza y apetito

---

## 📞 Próximos Pasos

1. **Verificar visualización correcta en todos los dispositivos**
2. **Crear versiones WebP optimizadas**
3. **Implementar lazy loading**
4. **Agregar más imágenes del menú y ambiente**
5. **Iniciar colección de fotos de clientes (UGC)**

---

**Documento actualizado:** 12 de marzo de 2026  
**Versión:** 1.1.0

