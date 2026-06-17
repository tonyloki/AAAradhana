package routes

import (
	"aaradhana/handlers/booking"

	"github.com/gofiber/fiber/v2"
)

func SetupBookingRoutes(router fiber.Router) {
	bookings := router.Group("/bookings")
	bookings.Post("/", booking.CreateBooking)
	bookings.Get("/", booking.ListBookings)
	bookings.Get("/:id", booking.GetBooking)
}
