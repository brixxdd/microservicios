package main

import (
	"database/sql"
	"fmt"
	"log"
	"os"

	_ "github.com/lib/pq"
)

// DB es la conexión global a la base de datos
var DB *sql.DB

// initDB inicializa la conexión a la base de datos
func initDB() {
	// Obtener variables de entorno
	dbHost := getEnv("DB_HOST", "localhost")
	dbPort := getEnv("DB_PORT", "5432")
	dbName := getEnv("DB_NAME", "microservices_db")
	dbUser := getEnv("DB_USER", "microservices_user")
	dbPassword := getEnv("DB_PASSWORD", "microservices_password")

	// Construir la cadena de conexión
	connStr := fmt.Sprintf("host=%s port=%s dbname=%s user=%s password=%s sslmode=disable",
		dbHost, dbPort, dbName, dbUser, dbPassword)

	// Conectar a la base de datos
	var err error
	DB, err = sql.Open("postgres", connStr)
	if err != nil {
		log.Fatal("Error conectando a la base de datos:", err)
	}

	// Verificar la conexión
	err = DB.Ping()
	if err != nil {
		log.Fatal("Error haciendo ping a la base de datos:", err)
	}

	log.Println("✅ Conectado a PostgreSQL exitosamente")
}

// getEnv obtiene una variable de entorno o devuelve un valor por defecto
func getEnv(key, defaultValue string) string {
	if value := os.Getenv(key); value != "" {
		return value
	}
	return defaultValue
}

// getAllUsersFromDB obtiene todos los usuarios de la base de datos
func getAllUsersFromDB() ([]User, error) {
	rows, err := DB.Query("SELECT id, email, name, password_hash FROM users ORDER BY id")
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var users []User
	for rows.Next() {
		var user User
		err := rows.Scan(&user.ID, &user.Email, &user.Name, &user.PasswordHash)
		if err != nil {
			return nil, err
		}
		users = append(users, user)
	}

	return users, nil
}

// getUserByEmailFromDB obtiene un usuario por email de la base de datos
func getUserByEmailFromDB(email string) (*User, error) {
	var user User
	err := DB.QueryRow("SELECT id, email, name, password_hash FROM users WHERE email = $1", email).
		Scan(&user.ID, &user.Email, &user.Name, &user.PasswordHash)
	
	if err != nil {
		if err == sql.ErrNoRows {
			return nil, nil // Usuario no encontrado
		}
		return nil, err
	}

	return &user, nil
} 