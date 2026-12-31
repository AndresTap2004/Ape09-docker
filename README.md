# APE N. 9 - Contenedores multi-stage y Docker Compose

## Requisitos
- Docker Engine / Docker Desktop y Docker Compose v2
- Git

## Puesta en marcha
1. Clonar el repositorio y entrar a la carpeta.
2. Copiar `.env.example` a `.env`.
3. Construir etapas y medir tamanos con `docker images`.
4. Levantar servicios con `docker compose up -d --build`.

## Verificacion
- Estado y puertos: `docker compose ps`
- Logs: `docker compose logs --tail=50 app`
- Comando interno: `docker compose exec app python --version`
