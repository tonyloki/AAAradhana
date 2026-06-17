package prasadam

import (
	"aaradhana/dto/booking"
)

type UpdateStatusRequest struct {
	Status string `json:"status"` // PENDING, PACKED, DISPATCHED, DELIVERED, CANCELLED
}

type PrasadamOrderDetailsResponse struct {
	booking.PrasadamOrderDTO
	BookingDetails *booking.BookingDetailsResponse `json:"booking_details,omitempty"`
}
