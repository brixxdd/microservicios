
package main

import (
	"encoding/json"
	"fmt"
	"log"
	"net/http"

	"github.com/gorilla/mux"
"golang.org/x/crypto/bcrypt"
"os"
)

// User struct representa la estructura de datos que esperamos del user-service
type User struct {
	ID           string `json:"id"`
	Email        string `json:"email"`
	Name         string `json:"name"`
	PasswordHash string `json:"passwordHash"`
}

// LoginRequest struct para el cuerpo de la petición de login
type LoginRequest struct {
	Email    string `json:"email"`
	Password string `json:"password"`
}

// loginHandler maneja las peticiones de login
func loginHandler(w http.ResponseWriter, r *http.Request) {
	var loginReq LoginRequest
	err := json.NewDecoder(r.Body).Decode(&loginReq)
	if err != nil {
		w.WriteHeader(http.StatusBadRequest)
		return
	}

	// --- 1. Comunicarse con el user-service (usando la variable de entorno) ---
	userSvcBaseURL := os.Getenv("USER_SERVICE_URL")
	if userSvcBaseURL == "" {
		userSvcBaseURL = "http://localhost:8081" // Valor por defecto si no está la variable
	}
	userSvcURL := fmt.Sprintf("%s/users/by-email/%s", userSvcBaseURL, loginReq.Email)

	resp, err := http.Get(userSvcURL)
	if err != nil {
		log.Printf("Error al llamar a user-service: %v", err)
		w.WriteHeader(http.StatusInternalServerError)
		return
	}
	defer resp.Body.Close()

	if resp.StatusCode == http.StatusNotFound {
		w.WriteHeader(http.StatusUnauthorized) // Usuario no encontrado
		fmt.Fprint(w, "Credenciales inválidas")
		return
	}

	var user User
	err = json.NewDecoder(resp.Body).Decode(&user)
	if err != nil {
		log.Printf("Error al decodificar la respuesta de user-service: %v", err)
		w.WriteHeader(http.StatusInternalServerError)
		return
	}

	// --- 2. Comparar la contraseña ---
	err = bcrypt.CompareHashAndPassword([]byte(user.PasswordHash), []byte(loginReq.Password))
	if err != nil {
		// Si la comparación falla, es un error de credenciales inválidas
		w.WriteHeader(http.StatusUnauthorized)
		fmt.Fprint(w, "Credenciales inválidas")
		return
	}

	// --- 3. Login exitoso (aquí iría la generación de JWT) ---
	w.Header().Set("Content-Type", "application/json")
	fmt.Fprint(w, `{"status":"Login exitoso!"}`)
}

func main() {
	r := mux.NewRouter()

	r.HandleFunc("/login", loginHandler).Methods("POST")

	log.Println("Servidor de autenticación corriendo en http://localhost:8082")
	log.Fatal(http.ListenAndServe(":8082", r))
}
