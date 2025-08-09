#!/bin/bash

# Script para manejar los microservicios con Docker
# Uso: ./docker-commands.sh [comando]

case "$1" in
    "build")
        echo "🔨 Construyendo imágenes..."
        docker-compose build
        ;;
    "up")
        echo "🚀 Levantando servicios..."
        docker-compose up -d
        ;;
    "down")
        echo "🛑 Deteniendo servicios..."
        docker-compose down
        ;;
    "restart")
        echo "🔄 Reiniciando servicios..."
        docker-compose restart
        ;;
    "logs")
        echo "📋 Mostrando logs..."
        docker-compose logs -f
        ;;
    "logs-user")
        echo "📋 Logs del user-service..."
        docker-compose logs -f user-service
        ;;
    "logs-auth")
        echo "📋 Logs del auth-service..."
        docker-compose logs -f auth-service
        ;;
    "logs-db")
        echo "📋 Logs de PostgreSQL..."
        docker-compose logs -f postgres
        ;;
    "status")
        echo "📊 Estado de los servicios..."
        docker-compose ps
        ;;
    "clean")
        echo "🧹 Limpiando contenedores e imágenes..."
        docker-compose down --rmi all --volumes --remove-orphans
        ;;
    "db-connect")
        echo "🗄️ Conectando a PostgreSQL..."
        docker-compose exec postgres psql -U microservices_user -d microservices_db
        ;;
    "db-backup")
        echo "💾 Creando backup de la base de datos..."
        docker-compose exec postgres pg_dump -U microservices_user microservices_db > backup_$(date +%Y%m%d_%H%M%S).sql
        echo "✅ Backup creado: backup_$(date +%Y%m%d_%H%M%S).sql"
        ;;
    "db-reset")
        echo "🔄 Reiniciando base de datos..."
        docker-compose down
        docker volume rm proyectomicroservicios_postgres_data
        docker-compose up -d
        ;;
    "test")
        echo "🧪 Probando servicios..."
        echo "Probando user-service..."
        curl -s http://localhost:8081/users | jq .
        echo ""
        echo "Probando auth-service..."
        curl -s -X POST -H "Content-Type: application/json" \
             -d '{"email": "brian@example.com", "password": "password123"}' \
             http://localhost:8082/login | jq .
        echo ""
        echo "Probando conexión a PostgreSQL..."
        docker-compose exec postgres pg_isready -U microservices_user
        ;;
    *)
        echo "Uso: $0 {build|up|down|restart|logs|logs-user|logs-auth|logs-db|status|clean|db-connect|db-backup|db-reset|test}"
        echo ""
        echo "Comandos disponibles:"
        echo "  build       - Construir las imágenes"
        echo "  up          - Levantar los servicios"
        echo "  down        - Detener los servicios"
        echo "  restart     - Reiniciar los servicios"
        echo "  logs        - Ver logs de todos los servicios"
        echo "  logs-user   - Ver logs del user-service"
        echo "  logs-auth   - Ver logs del auth-service"
        echo "  logs-db     - Ver logs de PostgreSQL"
        echo "  status      - Ver estado de los servicios"
        echo "  clean       - Limpiar contenedores e imágenes"
        echo "  db-connect  - Conectar a PostgreSQL"
        echo "  db-backup   - Crear backup de la BD"
        echo "  db-reset    - Reiniciar base de datos"
        echo "  test        - Probar los endpoints"
        exit 1
        ;;
esac 