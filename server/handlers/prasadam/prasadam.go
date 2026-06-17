package prasadam

import (
	"context"

	"aaradhana/config"
	"aaradhana/db"
	bookingDto "aaradhana/dto/booking"
	dto "aaradhana/dto/prasadam"
	"aaradhana/utils"

	"github.com/gofiber/fiber/v2"
	"github.com/google/uuid"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgtype"
)

// GetOrder retrieves detailed prasadam order information
func GetOrder(c *fiber.Ctx) error {
	orderIDStr := c.Params("id")
	orderID, err := uuid.Parse(orderIDStr)
	if err != nil {
		return utils.SendError(c, fiber.StatusBadRequest, "Invalid order ID format")
	}

	ctx := context.Background()
	q := db.New(config.DB)

	dbOrder, err := q.GetPrasadamOrderByID(ctx, orderID)
	if err != nil {
		if err == pgx.ErrNoRows {
			return utils.SendError(c, fiber.StatusNotFound, "Prasadam order not found")
		}
		return utils.SendError(c, fiber.StatusInternalServerError, "Failed to fetch prasadam order: "+err.Error())
	}

	response := dto.PrasadamOrderDetailsResponse{
		PrasadamOrderDTO: bookingDto.PrasadamOrderDTO{
			ID:                   dbOrder.ID.String(),
			BookingID:            utils.FromUUID(dbOrder.BookingID).String(),
			UserID:               dbOrder.UserID,
			ShippingName:         dbOrder.ShippingName,
			ShippingPhone:        dbOrder.ShippingPhone,
			ShippingAddressLine1: dbOrder.ShippingAddressLine1,
			ShippingAddressLine2: utils.FromText(dbOrder.ShippingAddressLine2),
			ShippingCity:         dbOrder.ShippingCity,
			ShippingState:        dbOrder.ShippingState,
			ShippingPincode:      dbOrder.ShippingPincode,
			FlatFee:              utils.NumericToFloat(dbOrder.FlatFee),
			Status:               dbOrder.Status,
			ShiprocketOrderID:    utils.FromText(dbOrder.ShiprocketOrderID),
			ShiprocketShipmentID: utils.FromText(dbOrder.ShiprocketShipmentID),
			TrackingNumber:       utils.FromText(dbOrder.TrackingNumber),
			TrackingURL:          utils.FromText(dbOrder.TrackingUrl),
			CreatedAt:            dbOrder.CreatedAt.Time,
			UpdatedAt:            dbOrder.UpdatedAt.Time,
		},
	}

	// Optionally resolve booking info if linked
	bookingID := utils.FromUUID(dbOrder.BookingID)
	if bookingID != uuid.Nil {
		dbBooking, err := q.GetBookingByID(ctx, bookingID)
		if err == nil {
			response.BookingDetails = &bookingDto.BookingDetailsResponse{
				ID:                  dbBooking.ID.String(),
				UserID:              dbBooking.UserID,
				TempleID:            dbBooking.TempleID,
				TempleName:          dbBooking.TempleName,
				DeityName:           dbBooking.DeityName,
				BookingDate:         utils.DateToString(dbBooking.BookingDate),
				BookingTime:         dbBooking.BookingTime,
				DevoteeName:         dbBooking.DevoteeName,
				DevoteeNakshatra:    dbBooking.DevoteeNakshatra,
				DevoteeGothram:      dbBooking.DevoteeGothram,
				HasPrasadamDelivery: dbBooking.HasPrasadamDelivery,
				AbhishekamFee:       utils.NumericToFloat(dbBooking.AbhishekamFee),
				PlatformFee:         utils.NumericToFloat(dbBooking.PlatformFee),
				Gst:                 utils.NumericToFloat(dbBooking.Gst),
				TotalAmount:         utils.NumericToFloat(dbBooking.TotalAmount),
				Status:              dbBooking.Status,
				CreatedAt:            dbBooking.CreatedAt.Time,
				UpdatedAt:            dbBooking.UpdatedAt.Time,
			}
		}
	}

	return utils.SendSuccess(c, "Prasadam order retrieved successfully", response)
}

// ListOrders lists all prasadam orders for a user
func ListOrders(c *fiber.Ctx) error {
	userID := c.Query("user_id", "devotee_user_123")

	ctx := context.Background()
	q := db.New(config.DB)

	dbOrders, err := q.ListPrasadamOrdersByUserID(ctx, userID)
	if err != nil {
		return utils.SendError(c, fiber.StatusInternalServerError, "Failed to list prasadam orders: "+err.Error())
	}

	var response []bookingDto.PrasadamOrderDTO
	for _, dbO := range dbOrders {
		response = append(response, bookingDto.PrasadamOrderDTO{
			ID:                   dbO.ID.String(),
			BookingID:            utils.FromUUID(dbO.BookingID).String(),
			UserID:               dbO.UserID,
			ShippingName:         dbO.ShippingName,
			ShippingPhone:        dbO.ShippingPhone,
			ShippingAddressLine1: dbO.ShippingAddressLine1,
			ShippingAddressLine2: utils.FromText(dbO.ShippingAddressLine2),
			ShippingCity:         dbO.ShippingCity,
			ShippingState:        dbO.ShippingState,
			ShippingPincode:      dbO.ShippingPincode,
			FlatFee:              utils.NumericToFloat(dbO.FlatFee),
			Status:               dbO.Status,
			ShiprocketOrderID:    utils.FromText(dbO.ShiprocketOrderID),
			ShiprocketShipmentID: utils.FromText(dbO.ShiprocketShipmentID),
			TrackingNumber:       utils.FromText(dbO.TrackingNumber),
			TrackingURL:          utils.FromText(dbO.TrackingUrl),
			CreatedAt:            dbO.CreatedAt.Time,
			UpdatedAt:            dbO.UpdatedAt.Time,
		})
	}

	return utils.SendSuccess(c, "Prasadam orders retrieved successfully", response)
}

// UpdateStatus simulates Shiprocket status updates (or for testing)
func UpdateStatus(c *fiber.Ctx) error {
	orderIDStr := c.Params("id")
	orderID, err := uuid.Parse(orderIDStr)
	if err != nil {
		return utils.SendError(c, fiber.StatusBadRequest, "Invalid order ID format")
	}

	req := new(dto.UpdateStatusRequest)
	if err := c.BodyParser(req); err != nil {
		return utils.SendError(c, fiber.StatusBadRequest, "Invalid request body")
	}

	if req.Status == "" {
		return utils.SendError(c, fiber.StatusBadRequest, "Status field is required")
	}

	ctx := context.Background()
	q := db.New(config.DB)

	// Verify order exists
	_, err = q.GetPrasadamOrderByID(ctx, orderID)
	if err != nil {
		if err == pgx.ErrNoRows {
			return utils.SendError(c, fiber.StatusNotFound, "Prasadam order not found")
		}
		return utils.SendError(c, fiber.StatusInternalServerError, "Failed to find order: "+err.Error())
	}

	// Update status
	dbOrder, err := q.UpdatePrasadamOrderStatus(ctx, db.UpdatePrasadamOrderStatusParams{
		ID:     orderID,
		Status: req.Status,
		// Keep existing Shiprocket details
		ShiprocketOrderID:    pgtype.Text{Valid: false},
		ShiprocketShipmentID: pgtype.Text{Valid: false},
		TrackingNumber:       pgtype.Text{Valid: false},
		TrackingUrl:          pgtype.Text{Valid: false},
	})
	if err != nil {
		return utils.SendError(c, fiber.StatusInternalServerError, "Failed to update order status: "+err.Error())
	}

	response := bookingDto.PrasadamOrderDTO{
		ID:                   dbOrder.ID.String(),
		BookingID:            utils.FromUUID(dbOrder.BookingID).String(),
		UserID:               dbOrder.UserID,
		ShippingName:         dbOrder.ShippingName,
		ShippingPhone:        dbOrder.ShippingPhone,
		ShippingAddressLine1: dbOrder.ShippingAddressLine1,
		ShippingAddressLine2: utils.FromText(dbOrder.ShippingAddressLine2),
		ShippingCity:         dbOrder.ShippingCity,
		ShippingState:        dbOrder.ShippingState,
		ShippingPincode:      dbOrder.ShippingPincode,
		FlatFee:              utils.NumericToFloat(dbOrder.FlatFee),
		Status:               dbOrder.Status,
		ShiprocketOrderID:    utils.FromText(dbOrder.ShiprocketOrderID),
		ShiprocketShipmentID: utils.FromText(dbOrder.ShiprocketShipmentID),
		TrackingNumber:       utils.FromText(dbOrder.TrackingNumber),
		TrackingURL:          utils.FromText(dbOrder.TrackingUrl),
		CreatedAt:            dbOrder.CreatedAt.Time,
		UpdatedAt:            dbOrder.UpdatedAt.Time,
	}

	return utils.SendSuccess(c, "Prasadam order status updated successfully", response)
}
