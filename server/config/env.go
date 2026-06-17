package config

import (
	"log"
	"os"

	"github.com/joho/godotenv"
)

type EnvConfig struct {
	DatabaseURL string
	Port        string
}

var Env *EnvConfig

func LoadEnv() {
	// Load .env if present
	_ = godotenv.Load()

	dbURL := os.Getenv("DATABASE_URL")
	if dbURL == "" {
		log.Println("Warning: DATABASE_URL not set in environment")
	}

	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}

	Env = &EnvConfig{
		DatabaseURL: dbURL,
		Port:        port,
	}
}
