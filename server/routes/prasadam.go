package routes

import (
	"aaradhana/handlers/prasadam"

	"github.com/gofiber/fiber/v2"
)

func SetupPrasadamRoutes(router fiber.Router) {
	orders := router.Group("/prasadam/orders")
	orders.Get("/", prasadam.ListOrders)
	orders.Get("/:id", prasadam.GetOrder)
	orders.Put("/:id/status", prasadam.UpdateStatus)
}
