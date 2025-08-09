package main

import (
	"encoding/json"
	"log"
	"net/http"

	"github.com/gorilla/mux"
	"golang.org/x/crypto/bcrypt"
)

// User struct representa un usuario
type User struct {
	ID           string `json:"id"`
	Email        string `json:"email"`
	Name         string `json:"name"`
	PasswordHash string `json:"passwordHash"`
}

// getAllUsers es el handler para obtener todos los usuarios
func getAllUsers(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "application/json")

	users, err := getAllUsersFromDB()
	if err != nil {
		log.Printf("Error obteniendo usuarios: %v", err)
		w.WriteHeader(http.StatusInternalServerError)
		json.NewEncoder(w).Encode(map[string]string{"error": "Error interno del servidor"})
		return
	}

	json.NewEncoder(w).Encode(users)
}

// getUserByEmail busca un usuario por su email
func getUserByEmail(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "application/json")
	params := mux.Vars(r)

	user, err := getUserByEmailFromDB(params["email"])
	if err != nil {
		log.Printf("Error obteniendo usuario por email: %v", err)
		w.WriteHeader(http.StatusInternalServerError)
		json.NewEncoder(w).Encode(map[string]string{"error": "Error interno del servidor"})
		return
	}

	if user == nil {
		w.WriteHeader(http.StatusNotFound)
		json.NewEncoder(w).Encode(map[string]string{"error": "Usuario no encontrado"})
		return
	}

	json.NewEncoder(w).Encode(user)
}

func main() {
	// Inicializar la base de datos
	initDB()
	defer DB.Close()

	r := mux.NewRouter()

	// Rutas
	r.HandleFunc("/users", getAllUsers).Methods("GET")
	r.HandleFunc("/users/by-email/{email}", getUserByEmail).Methods("GET")

	log.Println("🚀 Servidor de usuarios corriendo en http://localhost:8081")
	log.Println("📊 Conectado a PostgreSQL")
	log.Fatal(http.ListenAndServe(":8081", r))
}

// hashPassword crea un hash bcrypt de una contraseña
func hashPassword(password string) string {
	hash, err := bcrypt.GenerateFromPassword([]byte(password), bcrypt.DefaultCost)
	if err != nil {
		log.Fatal(err) // En una app real, manejar esto más elegantemente
	}
	return string(hash)
}
