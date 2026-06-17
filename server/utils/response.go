package utils

import "github.com/gofiber/fiber/v2"

type JSONResponse struct {
	Success bool        `json:"success"`
	Message string      `json:"message,omitempty"`
	Data    interface{} `json:"data,omitempty"`
}

func SendSuccess(c *fiber.Ctx, message string, data interface{}, status ...int) error {
	statusCode := fiber.StatusOK
	if len(status) > 0 {
		statusCode = status[0]
	}
	return c.Status(statusCode).JSON(JSONResponse{
		Success: true,
		Message: message,
		Data:    data,
	})
}

func SendError(c *fiber.Ctx, statusCode int, message string) error {
	return c.Status(statusCode).JSON(JSONResponse{
		Success: false,
		Message: message,
	})
}
