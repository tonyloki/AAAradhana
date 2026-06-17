package booking

import "time"

type CreateBookingRequest struct {
	UserID              string `json:"user_id"`
	UserName            string `json:"user_name"`
	UserAddress         string `json:"user_address"`
	TempleID            string `json:"temple_id"`
	TempleName          string `json:"temple_name"`
	DeityName           string `json:"deity_name"`
	BookingDate         string `json:"booking_date"` // format YYYY-MM-DD
	BookingTime         string `json:"booking_time"` // format HH:MM AM/PM
	DevoteeName         string `json:"devotee_name"`
	DevoteeRelationship string `json:"devotee_relationship"`
	DevoteeNakshatra    string `json:"devotee_nakshatra"`
	DevoteeGothram      string `json:"devotee_gothram"`
	HasPrasadamDelivery bool   `json:"has_prasadam_delivery"`

	// Shipping details (optional, only if HasPrasadamDelivery is true)
	ShippingName         string `json:"shipping_name"`
	ShippingPhone        string `json:"shipping_phone"`
	ShippingAddressLine1 string `json:"shipping_address_line1"`
	ShippingAddressLine2 string `json:"shipping_address_line2"`
	ShippingCity         string `json:"shipping_city"`
	ShippingState        string `json:"shipping_state"`
	ShippingPincode      string `json:"shipping_pincode"`
}

type BookingItemDTO struct {
	ID        string  `json:"id"`
	BookingID string  `json:"booking_id"`
	ItemName  string  `json:"item_name"`
	Price     float64 `json:"price"`
	Quantity  int32   `json:"quantity"`
}

type PrasadamOrderDTO struct {
	ID                   string    `json:"id"`
	BookingID            string    `json:"booking_id"`
	UserID               string    `json:"user_id"`
	ShippingName         string    `json:"shipping_name"`
	ShippingPhone        string    `json:"shipping_phone"`
	ShippingAddressLine1 string    `json:"shipping_address_line1"`
	ShippingAddressLine2 string    `json:"shipping_address_line2"`
	ShippingCity         string    `json:"shipping_city"`
	ShippingState        string    `json:"shipping_state"`
	ShippingPincode      string    `json:"shipping_pincode"`
	FlatFee              float64   `json:"flat_fee"`
	Status               string    `json:"status"`
	ShiprocketOrderID    string    `json:"shiprocket_order_id"`
	ShiprocketShipmentID string    `json:"shiprocket_shipment_id"`
	TrackingNumber       string    `json:"tracking_number"`
	TrackingURL          string    `json:"tracking_url"`
	CreatedAt            time.Time `json:"created_at"`
	UpdatedAt            time.Time `json:"updated_at"`
}

type BookingDetailsResponse struct {
	ID                  string            `json:"id"`
	UserID              string            `json:"user_id"`
	UserName            string            `json:"user_name"`
	UserAddress         string            `json:"user_address"`
	TempleID            string            `json:"temple_id"`
	TempleName          string            `json:"temple_name"`
	DeityName           string            `json:"deity_name"`
	BookingDate         string            `json:"booking_date"`
	BookingTime         string            `json:"booking_time"`
	DevoteeName         string            `json:"devotee_name"`
	DevoteeRelationship string            `json:"devotee_relationship"`
	DevoteeNakshatra    string            `json:"devotee_nakshatra"`
	DevoteeGothram      string            `json:"devotee_gothram"`
	HasPrasadamDelivery bool              `json:"has_prasadam_delivery"`
	AbhishekamFee       float64           `json:"abhishekam_fee"`
	PlatformFee         float64           `json:"platform_fee"`
	Gst                 float64           `json:"gst"`
	TotalAmount         float64           `json:"total_amount"`
	Status              string            `json:"status"`
	CreatedAt           time.Time         `json:"created_at"`
	UpdatedAt           time.Time         `json:"updated_at"`
	Items               []BookingItemDTO  `json:"items,omitempty"`
	PrasadamOrder       *PrasadamOrderDTO `json:"prasadam_order,omitempty"`
}
