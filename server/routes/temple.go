package routes

import (
	"aaradhana/handlers/temple"

	"github.com/gofiber/fiber/v2"
)

func SetupTempleRoutes(router fiber.Router) {
	templeGroup := router.Group("/temples")
	templeGroup.Get("/", temple.ListTemples)
}
