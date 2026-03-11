# 🔧 Guía Técnica - Café Coketin

## Requisitos Técnicos

### Navegadores Soportados
- ✅ Chrome 90+
- ✅ Firefox 88+
- ✅ Safari 14+
- ✅ Edge 90+
- ✅ Navegadores móviles modernos

### Dependencias Externas
- **Google Fonts:** Merriweather + Lato
- **FontAwesome:** Iconos (CDN)
- **Google Maps Embed:** Para ubicación

**NO requiere compilación ni build process**

---

## Estructura de Variables CSS

Todas las variables están en :root / styles.css

```css
/* COLORES PRINCIPALES */
--verde-salvia: #a8b8a8
--verde-palido: #d4e8d4
--crema: #f5f1e8
--beige-calido: #e8dcc8
--marron-cafe: #8b7355
--marron-oscuro: #5d4a3a

/* TIPOGRAFÍA */
--font-serif: 'Merriweather', serif
--font-sans: 'Lato', sans-serif

/* ESPACIOS (Sistema 4px) */
--spacing-xs: 0.5rem (8px)
--spacing-sm: 1rem (16px)
--spacing-md: 1.5rem (24px)
--spacing-lg: 2rem (32px)
--spacing-xl: 3rem (48px)
--spacing-2xl: 4rem (64px)

/* TRANSICIONES */
--transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94)
```

### Cómo Personalizar Colores
1. Abrir `css/styles.css`
2. Localizar la sección `:root`
3. Cambiar valores HEX
4. Los cambios aplican a toda la página

---

## Estructura del HTML

### Header
```html
<header class="header" id="navbar">
    <!-- Logotipo y navegación -->
</header>
```
**Propiedades:**
- Sticky en scroll
- Menú hamburguesa automático en <768px
- Cambio dinámico de sombra al scroll

### Secciones Principales
```html
<section id="inicio">        <!-- Hero -->
<section id="sobre-nosotros"> <!-- About -->
<section id="menu">          <!-- Menu tabs -->
<section id="galeria">       <!-- Gallery -->
<section id="contacto">      <!-- Contact form -->
<footer class="footer">      <!-- Footer -->
```

### Clases CSS Clave
- `.container` - Contenedor con ancho máximo
- `.btn-primary` - Botones principales
- `.menu-item` - Artículos del menú
- `.tab-content` - Contenido de pestañas
- `.floating-buttons` - Botones flotantes

---

## JavaScript - Funciones Principales

### Sistema de Pestañas
```javascript
// Cambia contenido al clickear botón de pestaña
const tabBtns = document.querySelectorAll('.tab-btn');
const tabContents = document.querySelectorAll('.tab-content');

tabBtns.forEach(btn => {
    btn.addEventListener('click', () => {
        // Muestra tab correspondiente
    });
});
```

### Menú Hamburguesa
```javascript
// Para dispositivos <768px
const hamburger = document.getElementById('hamburger');
hamburger.addEventListener('click', () => {
    navMenu.classList.toggle('active');
});
```

### Manejo de Formulario
```javascript
// Validación básica y envío
const contactForm = document.getElementById('contact-form');
contactForm.addEventListener('submit', (e) => {
    e.preventDefault();
    // Verificar campos llenos
    // Aquí conectar con backend/servicio email
});
```

### Intersection Observer
```javascript
// Anima elementos al hacer scroll
const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.style.opacity = '1';
        }
    });
});
```

---

## Responsive Breakpoints

```css
/* Desktop: 1200px+ */
/* Tablet: 769px - 1199px */
/* Mobile: 480px - 768px */
/* Mobile Pequeño: <480px */
```

### Mobile First Approach
Estilos base = móvil  
Media queries = aumentar tamaño

---

## Mejora: Agregar Imágenes

### Paso 1: Preparar Imágenes
```
Tamaños recomendados:
- Hero: 1920x1080px
- Galería: 400x400px
- Thumbnail: 200x200px
```

### Paso 2: Optimizar
```bash
# Usar herramientas online:
# - TinyPNG.com
# - Compressor.io
# - ImageOptim.com
```

### Paso 3: Guardar en Carpeta
```
Coketin/images/
├── hero-banner.jpg
├── gallery-1.jpg
├── gallery-2.jpg
...
```

### Paso 4: Actualizar HTML
```html
<!-- En lugar de gradiente: -->
<div class="hero-background" style="background-image: url('images/hero-banner.jpg');"></div>

<!-- En galería: -->
<div class="gallery-item">
    <img src="images/gallery-1.jpg" alt="Descripción">
</div>
```

---

## Performance Optimization

### Checklist de Velocidad
- ☐ Imágenes <100KB cada una (usar WebP si es posible)
- ☐ CSS minificado
- ☐ JavaScript sin código no utilizado
- ☐ Lazy loading en imágenes
- ☐ Cache headers configurados (servidor)

### Core Web Vitals Target
- **LCP** (Largest Contentful Paint): <2.5s
- **FID** (First Input Delay): <100ms
- **CLS** (Cumulative Layout Shift): <0.1

### Test Tools
- Google PageSpeed Insights
- GTmetrix
- WebPageTest.org

---

## SEO Fundamentals

### Dentro de la Página
- ✅ Titles únicos y descriptivos
- ✅ Meta descriptions
- ✅ Headings en orden (h1, h2, h3)
- ✅ Alt text en imágenes
- ✅ Enlaces internos con anchor text descriptivo

### Técnico
- ✅ Mobile responsive
- ✅ Velocidad de carga
- ✅ SSL certificate (HTTPS)
- ✅ XML Sitemap
- ✅ robots.txt

### Contenido Clave
```html
<title>Café Coketin - Cafetería en Oviedo</title>
<meta name="description" content="...">
<h1>Café Coketin - El sabor de siempre, con el corazón de Colombia</h1>
```

---

## Hosting y Deployment

### Opciones SIN COSTO
1. **Netlify** (Recomendado)
   - Conectar repositorio Git
   - Deploy automático
   - SSL gratis

2. **Vercel**
   - Optimización automática
   - CDN global
   - SSL gratis

3. **GitHub Pages**
   - Hospedaje directo desde repo
   - Dominio personalizado

### Con Costo (Bajo)
- **SiteGround** (~$3-5/mes)
- **Bluehost** (~$2-10/mes)
- **HostGator** (~$2-5/mes)

---

## Seguridad Básica

### Headers de Seguridad (Recomendado)
```
X-Content-Type-Options: nosniff
X-Frame-Options: SAMEORIGIN
X-XSS-Protection: 1; mode=block
Content-Security-Policy: default-src 'self'
```

### Prácticas
- ✅ Usar HTTPS siempre
- ✅ Validar formularios (cliente + servidor)
- ✅ No guardar datos sensibles en HTML
- ✅ Sanitizar inputs del usuario

---

## Mantenimiento Regular

### Semanal
```
□ Revisar formulario de contacto
□ Chequear links rotos
```

### Mensual
```
□ Actualizar información de horarios/menú
□ Revisar analytics
□ Responder emails de contacto
```

### Trimestral
```
□ Optimizar imágenes
□ Revisar SEO
□ Analizar traffic patterns
```

### Semestral
```
□ Actualizar bibliotecas externas (FontAwesome, etc.)
□ Revisar compatibilidad navegadores
□ Hacer backup completo
```

---

## Troubleshooting Común

### Problema: No carga el sitio
**Solución:**
1. Abrir DevTools (F12)
2. Revisar Console por errores
3. Revisar Network por recursos 404
4. Verificar ruta correcta de archivos

### Problema: Menú hamburguesa no funciona
**Solución:**
- Verificar `hamburger` element existe
- Revisar que script.js se carga
- Verificar clases CSS en browser

### Problema: Formulario no envía
**Solución:**
- Verificar que email service está configurado
- Revisar form.onsubmit no está bloqueado
- Chequear headers de CORS si es API remota

### Problema: Imágenes se ven pixeladas
**Solución:**
- Aumentar resolución de imágenes
- Usar formato WebP si es posible
- Implementar responsive images con srcset

---

## Extensiones Navegador Útiles

Para desarrollo:
- **VS Code Extensions:**
  - ES7+ React/Redux/React-Native snippets
  - Prettier - Code formatter
  - HTML to CSS autocompletion
  - Live Server

- **DevTools Útiles:**
  - Responsively App (testing responsive)
  - DevTools (Chrome/Firefox)
  - PageSpeed Insights

---

## Recursos de Aprendizaje

### HTML/CSS/JS
- MDN Web Docs (https://developer.mozilla.org)
- FreeCodeCamp.org
- Codecademy.com

### Diseño Web
- Design System Checklist (designsystemchecklist.com)
- Nielsen Norman Group (usability)

### SEO/Performance
- Google Search Central
- Web.dev by Google
- Moz.com

---

## Contacto Soporte

Para dudas técnicas durante desarrollo:
1. Revisar este archivo
2. Consultar README.md
3. Buscar en MDN Web Docs
4. Preguntar en StackOverflow

---

**Documento generado:** 2026-03-12
**Versión:** 1.0.0

