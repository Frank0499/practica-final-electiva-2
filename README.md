# Practica Final DevOps CI/CD (Electiva 2)

Proyecto de ejemplo **Hola Mundo** con Express + pruebas unitarias (Jest), **Dockerfile** y **GitHub Actions** para:
1) Instalar dependencias
2) Ejecutar pruebas
3) Construir y subir imagen a **Docker Hub**
4) Desplegar a **Render** mediante un Deploy Hook

## Requisitos
- Cuenta en Docker Hub con un repositorio: `practica-final-electiva-2` (o cambia el nombre en el workflow).
- Servicio creado en [Render](https://render.com) (Web Service - Node) configurado con tu repo o imagen Docker.
  - En Render crea un **Deploy Hook** (Settings → Deploy Hooks) y copia la URL.
- Agregar **Secrets** al repositorio en GitHub (Settings → Secrets and variables → Actions):
  - `DOCKERHUB_USERNAME` → tu usuario de Docker Hub.
  - `DOCKERHUB_TOKEN` → token o PAT de Docker Hub con permiso para push.
  - `RENDER_DEPLOY_HOOK` → URL del deploy hook de tu servicio en Render.

> El workflow hace push de la imagen con dos etiquetas: `latest` (solo en `main`) y el `SHA` del commit.
> Al hacer push a `main`, también dispara el Deploy Hook de Render.

## Uso local
```bash
npm ci
npm test
npm start
# http://localhost:3000
```

## Ejecutar con Docker
```bash
docker build -t practica-final-electiva-2 .
docker run -p 3000:3000 practica-final-electiva-2
# http://localhost:3000
```

## Estructura
```text
src/
  app.js       # Express app
  index.js     # server bootstrap
test/
  app.test.js  # Jest + supertest
Dockerfile
.dockerignore
.github/workflows/ci-cd.yml
```
