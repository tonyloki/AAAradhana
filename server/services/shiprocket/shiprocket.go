package shiprocket

import (
	"fmt"
	"math/rand"
	"time"
)

type ShipmentDetails struct {
	OrderID     string
	ShipmentID  string
	TrackingNo  string
	TrackingURL string
}

func CreateShipment(devoteeName string, phone string, pincode string) (*ShipmentDetails, error) {
	// Generate realistic dummy tracking details
	r := rand.New(rand.NewSource(time.Now().UnixNano()))
	orderID := fmt.Sprintf("SR-%d", r.Intn(900000)+100000)
	shipmentID := fmt.Sprintf("SH-%d", r.Intn(9000000)+1000000)
	trackingNo := fmt.Sprintf("ARR%dIN", r.Intn(900000000)+100000000)
	trackingURL := fmt.Sprintf("https://track.shiprocket.co/tracking/%s", trackingNo)

	return &ShipmentDetails{
		OrderID:     orderID,
		ShipmentID:  shipmentID,
		TrackingNo:  trackingNo,
		TrackingURL: trackingURL,
	}, nil
}
