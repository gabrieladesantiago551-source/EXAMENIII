# Ejercicio 12 — Mantenimiento de Mascotas

Aplicación web estática con CRUD de mascotas usando la plantilla adminHMD.

## Estructura del proyecto

```
├── Dockerfile
├── .gitignore
├── README.md
└── adminhmd-1.0.0/
    ├── html/
    │   └── mascotas.html   ← página principal
    ├── assets/
    │   ├── css/
    │   ├── js/
    │   └── images/
    └── ...
```

## Cómo subir a GitHub y desplegar en Render

### 1. Subir a GitHub

```bash
git init
git add .
git commit -m "Ejercicio 12 - Mantenimiento de Mascotas"
git branch -M main
git remote add origin https://github.com/TU_USUARIO/TU_REPO.git
git push -u origin main
```

### 2. Desplegar en Render

1. Entra a [render.com](https://render.com) e inicia sesión.
2. Clic en **New → Web Service**.
3. Conecta tu repositorio de GitHub.
4. Configura el servicio:
   - **Environment:** `Docker`
   - **Branch:** `main`
5. Clic en **Create Web Service**.
6. Render construye la imagen y despliega automáticamente.

La URL pública será algo como: `https://tu-servicio.onrender.com`
y abrirá directamente en `mascotas.html`.
