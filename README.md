# Notas Arranca Capital - Instalador y Orquestador (Docker)

Este es el repositorio central (orquestador) diseñado para descargar, configurar y ejecutar de manera unificada todo el ecosistema de **Notas Arranca Capital** utilizando Docker Compose.

Este proyecto enlaza dos servicios principales que trabajan en conjunto para ofrecer una plataforma robusta de gestión de tareas:

1. **Backend (API REST):** [prueba-tecnica-arranca-back](https://github.com/Neradkiller/prueba-tecnica-arranca-back)
2. **Frontend (SPA):** [prueba-tecnca-arranca-front](https://github.com/Neradkiller/prueba-tecnca-arranca-front)

> [!TIP]
> **Explora los detalles técnicos:** Al abrir cada una de las carpetas de los proyectos (`notas-arranca-capital-back` y `notas-arranca-capital-front`), encontrarás sus propios archivos `README.md` con descripciones profundas sobre su arquitectura, decisiones técnicas, esquemas de base de datos y guías de desarrollo individuales.

---

## 🌐 Ver en Vivo (Producción)
El proyecto se encuentra **desplegado y totalmente funcional** en la siguiente dirección:
👉 **[https://prueba-tecnca-arranca-front-cqark9q18-neradkillers-projects.vercel.app/](https://prueba-tecnca-arranca-front-cqark9q18-neradkillers-projects.vercel.app/)**

---

## 🚀 Instrucciones de Instalación y Ejecución

Sigue estos simples pasos para tener todo el ecosistema funcionando en tu entorno local en pocos minutos.

### 1. Ejecutar el Script Instalador Automático
He creado un script que descarga los repositorios en sus carpetas correctas, los actualiza si ya existen y genera automáticamente tu archivo `.env`.
Solo dale permisos (si es necesario) y ejecútalo:
```bash
chmod +x install.sh
./install.sh
```

*(El script detectará si necesitas el archivo `.env` y lo creará a partir del `.env.example`. Puedes dejar los valores por defecto para pruebas locales)*.

### 2. Construir y Levantar el Ecosistema
Ejecuta el siguiente comando para que Docker descargue las imágenes de las bases de datos y construya el código fuente del Frontend y Backend:
```bash
docker-compose up --build -d
```

### 3. ¡A probar! 🎉
Una vez finalizado el proceso (puede tardar un par de minutos la primera vez), los servicios estarán expuestos en:
- **Frontend (Plataforma UI)**: [http://localhost:8080](http://localhost:8080)
- **Backend (API & Swagger)**: [http://localhost:3000/api/docs](http://localhost:3000/api/docs)

*(Las bases de datos Postgres y Redis están corriendo de fondo y conectadas automáticamente por la red interna de Docker).*

---

## 📚 Resumen de Arquitectura de los Componentes

### ⚙️ Backend (NestJS)
API de alto rendimiento e integración segura para la persistencia transaccional.

**Stack y Metodología:**
- **Framework:** NestJS (Node.js 23+)
- **Persistencia y Caché:** PostgreSQL (vía TypeORM) y Redis (para throttling e invalidación inteligente por patrón de usuario).
- **Arquitectura:** Modular / Orientada a Servicios con separación de capas (Controladores, Servicios, Repositorios).
- **Seguridad en Profundidad:** 
  - Manejo de sesión state-less mediante **Tokens JWT emitidos como Cookies `HttpOnly`** (inmunes a inyecciones XSS convencionales).
  - Defensa contra Cross-Site Request Forgery (CSRF) mediante cabeceras obligatorias (`X-Requested-With`).
  - Límite de Peticiones (`ThrottlerGuard`) basado en Redis.
- **Testing:** Cobertura de pruebas unitarias (`jest`) y End-to-End validando todo el pipeline de seguridad.

### 🎨 Frontend (React + Vite)
Aplicación de una sola página (SPA) fluida, moderna y fuertemente tipada.

**Stack y Metodología:**
- **Framework:** React 18 + Vite + TypeScript.
- **Arquitectura UI:** Feature-Sliced Design (separación estricta de dominios de negocio) empleando sistema de diseño con **Tailwind CSS** y componentes base de **shadcn/ui**.
- **Gestión de Estado y Carga:** Utiliza **TanStack Query (React Query)** para caché local y sincronización en tiempo real aproximado (*Optimistic Updates*) e interacción asíncrona por **Scroll Infinito**, evitando librerías pesadas de DOM y en su lugar operando un `IntersectionObserver`.
- **Formularios:** Blindaje estricto de cliente uniendo **React Hook Form** + validación cruzada imperativa de **Zod**.
- **Integración Segura:** Cliente Axios globalmente parametrizado para inyectar credenciales (Cookies cruzadas) nativamente y reaccionar de manera transparente purgando la sesión ante rechazos `401 Unauthorized`.
