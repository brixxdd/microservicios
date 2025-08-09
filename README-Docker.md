# Microservicios con Docker

Este proyecto contiene dos microservicios dockerizados:
- **user-service** (puerto 8081)
- **auth-service** (puerto 8082)

## 🚀 Inicio Rápido

### 1. Construir las imágenes
```bash
./docker-commands.sh build
```

### 2. Levantar los servicios
```bash
./docker-commands.sh up
```

### 3. Verificar que funcionan
```bash
./docker-commands.sh test
```

## 📋 Comandos Disponibles

### Usando el script helper:
```bash
./docker-commands.sh [comando]
```

### Comandos disponibles:
- `build` - Construir las imágenes
- `up` - Levantar los servicios
- `down` - Detener los servicios
- `restart` - Reiniciar los servicios
- `logs` - Ver logs de todos los servicios
- `logs-user` - Ver logs del user-service
- `logs-auth` - Ver logs del auth-service
- `status` - Ver estado de los servicios
- `clean` - Limpiar contenedores e imágenes
- `test` - Probar los endpoints

### Usando Docker Compose directamente:
```bash
# Construir
docker-compose build

# Levantar
docker-compose up -d

# Ver logs
docker-compose logs -f

# Detener
docker-compose down
```

## 🌐 Endpoints Disponibles

### User Service (puerto 8081)
- `GET /users` - Obtener todos los usuarios
- `GET /users/by-email/{email}` - Obtener usuario por email

### Auth Service (puerto 8082)
- `POST /login` - Autenticar usuario

## 🔧 Configuración

### Variables de entorno:
- `USER_SERVICE_URL` - URL del user-service (configurada automáticamente)

### Redes:
- Los servicios se comunican a través de la red `microservices-network`

## 🧪 Pruebas

### Probar user-service:
```bash
curl http://localhost:8081/users
```

### Probar auth-service:
```bash
curl -X POST -H "Content-Type: application/json" \
     -d '{"email": "brian@example.com", "password": "password123"}' \
     http://localhost:8082/login
```

## 🐛 Troubleshooting

### Ver logs de un servicio específico:
```bash
./docker-commands.sh logs-user
./docker-commands.sh logs-auth
```

### Reiniciar servicios:
```bash
./docker-commands.sh restart
```

### Limpiar todo y empezar de nuevo:
```bash
./docker-commands.sh clean
./docker-commands.sh build
./docker-commands.sh up
``` 