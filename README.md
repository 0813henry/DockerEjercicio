# Hello World Docker App

Aplicacion Node.js simple que muestra "Hello World" en puerto 8080.

## Archivos

- `app.js` - aplicacion principal
- `package.json` - configuracion npm
- `Dockerfile` - imagen docker

## Comandos usados

### Construir imagen

```
docker build -t upc/hello:v1 .
```

### Ejecutar contenedor

```
docker run -d -p 8080:8080 --name hello-container upc/hello:v1
```

### Validar aplicacion

```
curl http://localhost:8080
```

### Entrar al contenedor

```
docker exec -it hello-container /bin/sh
```

### Crear archivo health

```
docker exec hello-container sh -c "echo 'ok' > /.health"
docker exec hello-container cat /.health
```

## Diferencia entre run y exec

**docker run** - crea y ejecuta un nuevo contenedor desde una imagen
**docker exec** - ejecuta comandos en un contenedor que ya esta corriendo

run crea contenedor nuevo, exec usa contenedor existente.

## Punto 3 - Tag y Push

### Etiquetar imagen

```
docker tag upc/hello:v1 hjpertuz/upc-hello:v1
```

### Login y Push

```
docker login
docker push hjpertuz/upc-hello:v1
```

### Evidencias

- Imagen local: `upc/hello:v1`
- Tag remoto: `hjpertuz/upc-hello:v1`
- Push exitoso: digest sha256:3d275df8f45fa2156997da9072459d6b8c5b77c08c08fc918ef88697f89c4463
