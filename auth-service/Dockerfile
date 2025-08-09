# Usar la imagen oficial de Go
FROM golang:1.23-alpine

# Establecer el directorio de trabajo
WORKDIR /app

# Copiar los archivos de dependencias
COPY go.mod go.sum ./

# Descargar las dependencias
RUN go mod download

# Copiar el código fuente
COPY . .

# Construir la aplicación
RUN go build -o main .

# Exponer el puerto
EXPOSE 8082

# Comando para ejecutar la aplicación
CMD ["./main"]
