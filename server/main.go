package main

import (
	"context"
	"log"
	"os"

	"aaradhana/config"
	"aaradhana/routes"

	"github.com/gofiber/fiber/v2"
	"github.com/gofiber/fiber/v2/middleware/cors"
	"github.com/gofiber/fiber/v2/middleware/logger"
)

func main() {
	// 1. Load env variables
	config.LoadEnv()

	// 2. Connect database
	config.ConnectDB()
	defer config.DB.Close()

	// 3. Auto-run schema migrations to ensure NeonDB tables exist
	runDatabaseMigrations()

	// 4. Create Go Fiber app
	app := fiber.New(fiber.Config{
		AppName: "Aaradhana API Server - Booking & Prasadam MVP",
	})

	// 5. Middleware
	app.Use(logger.New())
	app.Use(cors.New(cors.Config{
		AllowOrigins: "*",
		AllowHeaders: "Origin, Content-Type, Accept, Authorization, X-User-ID",
		AllowMethods: "GET, POST, PUT, DELETE, OPTIONS",
	}))

	// 6. Setup endpoints
	api := app.Group("/api")
	routes.SetupBookingRoutes(api)
	routes.SetupPrasadamRoutes(api)
	routes.SetupTempleRoutes(api)

	// Health check
	app.Get("/health", func(c *fiber.Ctx) error {
		return c.SendString("Aaradhana server is running healthy!")
	})

	// 7. Start listener
	log.Printf("Starting Aaradhana backend server on port %s...", config.Env.Port)
	if err := app.Listen(":" + config.Env.Port); err != nil {
		log.Fatalf("Server startup failed: %v", err)
	}
}

func runDatabaseMigrations() {
	log.Println("Applying database migrations from schema.sql...")
	schemaBytes, err := os.ReadFile("db/schema.sql")
	if err != nil {
		log.Fatalf("Failed to read schema.sql: %v", err)
	}

	_, err = config.DB.Exec(context.Background(), string(schemaBytes))
	if err != nil {
		log.Fatalf("Failed to apply database schema to NeonDB: %v", err)
	}
	log.Println("Database schema checked/applied successfully!")
}
