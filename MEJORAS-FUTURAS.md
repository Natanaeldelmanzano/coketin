# 🚀 Guía de Mejoras y Optimizaciones - Café Coketin

## Fase 1: Implementación Inmediata (1-2 semanas)

### 1.1 Agregar Imágenes Profesionales
**¿Qué hacer?**
Reemplazar los gradientes de la galería con fotos reales del café.

**Pasos:**
1. Hacer fotografías profesionales del local (mínimo 1024x768px)
2. Optimizar imágenes (comprimir a WebP o JPEG optimizado)
3. Guardar en `images/` con nombres descriptivos
4. Actualizar HTML galería con rutas reales

**Nombres sugeridos para archivos:**
```
images/
├── hero-banner.jpg          # Portada principal
├── tortilla-patata.jpg      # Plato estrella
├── sandwiches-vitrina.jpg   # Vitrina
├── arepas-huevo.jpg         # Especialidad colombiana
├── ambiente-barra.jpg       # Atmósfera del local
├── tarta-frutas.jpg         # Repostería
├── cafe-taza.jpg            # Café servido
└── team-photo.jpg           # Foto del equipo
```

### 1.2 Hacer Funcional el Formulario
**Opción A: Usar EmailJS (Gratis, fácil)**
```javascript
// 1. Registrarse en emailjs.com
// 2. Agregar script en HTML:
<script type="text/javascript" src="https://cdn.jsdelivr.net/npm/@emailjs/browser@3/dist/index.min.js"></script>

// 3. En script.js:
emailjs.init("YOUR_PUBLIC_KEY");

contactForm.addEventListener('submit', function(event) {
    event.preventDefault();
    emailjs.sendForm('service_id', 'template_id', this)
        .then(() => alert('¡Mensaje enviado!'))
        .catch(err => console.log(err));
});
```

**Opción B: Usar Formspree (Recomendado)**
```html
<form action="https://formspree.io/f/your_form_id" method="POST">
    <!-- campos del formulario -->
</form>
```

**Opción C: Backend propio (Node.js + Express + Nodemailer)**
```javascript
// Backend simple con Express
app.post('/api/contact', (req, res) => {
    // Validar y enviar email
});
```

### 1.3 Conectar Redes Sociales
Actualizar URLs en archivo HTML:
- Instagram: `https://instagram.com/cafecoketin`
- Facebook: `https://facebook.com/cafecoketin`
- TikTok: `https://tiktok.com/@cafecoketin`
- WhatsApp: `https://wa.me/34985000000` (reemplazar número)

### 1.4 Información de Contacto Real
Editar en `index.html`:
```html
<!-- Cambiar estos valores -->
<p>+34 985 000 000</p>          <!-- Teléfono real -->
<p>C. Foncalada, 12</p>         <!-- ✓ Correcto -->
<p>info@cafecoketin.com</p>     <!-- Email actual -->
<iframe src="..." />             <!-- Coordinates reales -->
```

---

## Fase 2: Mejoras de Funcionalidad (2-4 semanas)

### 2.1 Agregar Lightbox a Galería
**Con Lightbox2:**
```html
<!-- Agregar en <head> -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/lightbox2/2.11.4/css/lightbox.min.css" rel="stylesheet">

<!-- Envolver imágenes -->
<a href="images/image.jpg" data-lightbox="gallery" data-title="Descripción">
    <img src="images/image-thumb.jpg" alt="Descripción">
</a>

<!-- Script -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/lightbox2/2.11.4/js/lightbox.min.js"></script>
```

### 2.2 Implementar Reservas Online
**Con Google Calendar + Plugin:**
- Calendario integrado para mostrar disponibilidad
- Sistema simple de horarios en formulario

**HTML agregado:**
```html
<label for="horario">Horario de la reserva</label>
<select id="horario" name="horario">
    <option>12:00 - Desayuno</option>
    <option>14:00 - Comida</option>
    <option>16:00 - Merienda</option>
    <option>19:00 - Cena</option>
</select>
```

### 2.3 Menú en PDF Descargable
```html
<!-- Agregar botón en sección menú -->
<a href="docs/menu.pdf" download class="btn btn-secondary">
    📄 Descargar Menú PDF
</a>
```

### 2.4 Feed de Instagram Integrado
**Con Instagram Feed Plugin:**
```html
<div id="instafeed"></div>
<script src="https://instafeedjs.com/js/instafeed.min.js"></script>
<script>
    var feed = new Instafeed({
        accessToken: 'YOUR_INSTAGRAM_TOKEN',
        target: 'instafeed',
        limit: 12
    });
    feed.run();
</script>
```

### 2.5 Reseñas y Testimonios
**Agregar sección nueva:**
```html
<section class="testimonios" id="testimonios">
    <div class="testimonial-card">
        <p>"¡La mejor tortilla de Oviedo!"</p>
        <span class="author">- Juan García</span>
        <span class="rating">⭐⭐⭐⭐⭐</span>
    </div>
</section>
```

---

## Fase 3: SEO y Marketing (1-2 semanas)

### 3.1 Mejorar Metadata y SEO
```html
<!-- En <head>, actualizar: -->
<title>Café Coketin - Cafetería Premium en Oviedo</title>
<meta name="description" content="Café 100% Arábica desde Colombia, desayunos asturianos y repostería casera en Oviedo. Tradición desde 1968.">
<meta name="keywords" content="café, cafetería, Oviedo, desayuno, colombiano, asturiano">

<!-- Open Graph para redes -->
<meta property="og:title" content="Café Coketin">
<meta property="og:description" content="El sabor de siempre, con el corazón de Colombia">
<meta property="og:image" content="images/og-image.jpg">
<meta property="og:url" content="https://cafecoketin.com">
```

### 3.2 Schema.org Markup
```html
<script type="application/ld+json">
{
    "@context": "https://schema.org",
    "@type": "Restaurant",
    "name": "Café Coketin",
    "image": "images/logo.jpg",
    "description": "Cafetería con tradición asturiana e influencia colombiana",
    "address": {
        "@type": "PostalAddress",
        "streetAddress": "C. Foncalada, 12",
        "addressLocality": "Oviedo",
        "postalCode": "33003",
        "addressCountry": "ES"
    },
    "telephone": "+34985000000",
    "url": "https://cafecoketin.com",
    "openingHoursSpecification": [
        {
            "@type": "OpeningHoursSpecification",
            "dayOfWeek": ["Monday", "Friday"],
            "opens": "07:00",
            "closes": "21:00"
        }
    ]
}
</script>
```

### 3.3 Google Analytics y Tracking
```html
<!-- Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_ID"></script>
<script>
    window.dataLayer = window.dataLayer || [];
    function gtag(){dataLayer.push(arguments);}
    gtag('js', new Date());
    gtag('config', 'GA_XXXXX');
</script>
```

### 3.4 Sitemap y Robots.txt
**robots.txt:**
```
User-agent: *
Allow: /
Disallow: /admin

Sitemap: https://cafecoketin.com/sitemap.xml
```

**sitemap.xml:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
    <url>
        <loc>https://cafecoketin.com</loc>
        <priority>1.0</priority>
    </url>
    <!-- más URLs -->
</urlset>
```

---

## Fase 4: Optimización de Performance (1 semana)

### 4.1 Compresión de Imágenes
**Herramientas:**
- TinyPNG (https://tinypng.com)
- ImageOptim (macOS)
- PNGQuant (Windows)

**Target:**
- Reducir imágenes >80% sin perder calidad
- Usar WebP para navegadores modernos

### 4.2 Lazy Loading
```html
<img src="image.jpg" loading="lazy" alt="Descripción">
```

### 4.3 Minificación
**CSS y JavaScript:**
```bash
# En terminales, usar:
npx cssnano styles.css
npx terser script.js -o script.min.js
```

### 4.4 Caché del Navegador
**Agregar headers (si tienes control del servidor):**
```
Cache-Control: public, max-age=31536000
```

---

## Fase 5: Funcionalidades Avanzadas (Opcional)

### 5.1 Blog
Agregar sección de noticias y recetas:
```html
<section class="blog">
    <article>
        <h3>Receta: Arepa de Huevo Casera</h3>
        <p>Paso a paso...</p>
    </article>
</section>
```

### 5.2 Carrito de Compras (Para venta online)
Integrar **Stripe** o **PayPal**

### 5.3 App Móvil
Considerar PWA (Progressive Web App) o app nativa

### 5.4 Chatbot
Integrar **Chatbot.com** o similar para atención al cliente

---

## Checklist de Implementación

```
FASE 1:
☐ Tomar fotos profesionales del local
☐ Optimizar imágenes
☐ Subir imágenes a carpeta images/
☐ Actualizar galería con fotos reales
☐ Configurar EmailJS o Formspree para formulario
☐ Verificar enlaces de redes sociales
☐ Actualizar teléfono y email reales

FASE 2:
☐ Implementar Lightbox en galería
☐ Agregar sistema simple de reservas
☐ Crear PDF del menú
☐ Integrar feed de Instagram
☐ Agregar sección de testimonios

FASE 3:
☐ Mejorar meta tags
☐ Implementar Schema.org
☐ Configurar Google Analytics
☐ Crear robots.txt
☐ Crear sitemap.xml

FASE 4:
☐ Comprimir todas las imágenes
☐ Minificar CSS y JS
☐ Implementar lazy loading
☐ Probar core web vitals

FASE 5:
☐ Considerar blog
☐ Analizar viabilidad de tienda online
☐ Evaluar desarrollo de app
```

---

## Recursos Útiles

### Herramientas SIN COSTO
- **Hospedaje:** Vercel, Netlify, GitHub Pages
- **Email Marketing:** Mailchimp
- **Reservas:** CalendlyHub, Acuityscheduling (free tier)
- **Análisis:** Google Analytics, Hotjar
- **Imágenes:** Unsplash, Pexels, Pixabay
- **Iconos:** FontAwesome, Feather Icons

### Plataformas Recomendadas
- **Dominio:** Namecheap, GoDaddy
- **Hospedaje + Email:** SiteGround, Bluehost
- **E-commerce:** Shopify, WooCommerce

### Librerías JavaScript Útiles
- **Slider:** Swiper.js
- **Animaciones:** AOS (Animate on Scroll)
- **Validación formularios:** Parsley.js
- **Modal:** Tingle.js
- **Tablas interactivas:** DataTables

---

## Soporte y Mantenimiento

**Revisiones recomendadas:**
- Mensual: Revisar formularios, chequear links rotos
- Trimestral: Actualizar contenido, agregar nuevos platos
- Semestral: Revisar analytics, optimizar performance

**Seguridad:**
- Mantener certificado SSL actualizado
- Hacer backups mensuales
- Actualizar librerías JavaScript regularmente

---

**Última actualización:** 12 de marzo de 2026
**Responsable:** Team Café Coketin

