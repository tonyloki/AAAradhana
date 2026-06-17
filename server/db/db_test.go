package db

import (
	"context"
	"os"
	"testing"
	"time"

	"github.com/jackc/pgx/v5/pgtype"
	"github.com/jackc/pgx/v5/pgxpool"
	"github.com/joho/godotenv"
)

func TestDatabaseOperations(t *testing.T) {
	// Try loading .env from parent directory
	_ = godotenv.Load("../.env")

	dbURL := os.Getenv("DATABASE_URL")
	if dbURL == "" {
		t.Fatal("DATABASE_URL environment variable is not set")
	}

	ctx, cancel := context.WithTimeout(context.Background(), 15*time.Second)
	defer cancel()

	config, err := pgxpool.ParseConfig(dbURL)
	if err != nil {
		t.Fatalf("Failed to parse database URL: %v", err)
	}

	pool, err := pgxpool.NewWithConfig(ctx, config)
	if err != nil {
		t.Fatalf("Failed to connect to database: %v", err)
	}
	defer pool.Close()

	err = pool.Ping(ctx)
	if err != nil {
		t.Fatalf("Database ping failed: %v", err)
	}
	t.Log("Successfully connected to database!")

	// Read schema.sql and apply it to ensure fresh tables
	schemaBytes, err := os.ReadFile("schema.sql")
	if err != nil {
		// Try parent directory if running from somewhere else
		schemaBytes, err = os.ReadFile("../db/schema.sql")
		if err != nil {
			t.Fatalf("Failed to read schema.sql: %v", err)
		}
	}

	_, err = pool.Exec(ctx, string(schemaBytes))
	if err != nil {
		t.Fatalf("Failed to run schema migrations: %v", err)
	}
	t.Log("Successfully applied schema migrations!")

	// Initialize queries
	queries := New(pool)

	// Define test numeric values
	var fee pgtype.Numeric
	fee.Scan("100.00")
	var zero pgtype.Numeric
	zero.Scan("0.00")

	// 1. Create a test booking
	testUser := "test-user-123"
	bookingDate := pgtype.Date{Time: time.Now(), Valid: true}
	booking, err := queries.CreateBooking(ctx, CreateBookingParams{
		UserID:              testUser,
		UserName:            "Test User",
		UserAddress:         "123 Test St",
		TempleID:            "temple-abc",
		TempleName:          "Test Temple",
		DeityName:           "Test Deity",
		BookingDate:         bookingDate,
		BookingTime:         "10:00 AM",
		DevoteeName:         "John Doe",
		DevoteeNakshatra:    "Krittika",
		DevoteeGothram:      "Shiva",
		HasPrasadamDelivery: true,
		AbhishekamFee:       fee,
		PlatformFee:         zero,
		Gst:                 zero,
		TotalAmount:         fee,
		Status:              "PENDING",
	})
	if err != nil {
		t.Fatalf("CreateBooking failed: %v", err)
	}
	t.Logf("Created booking with ID: %s", booking.ID)

	// 2. Create a booking item
	item, err := queries.CreateBookingItem(ctx, CreateBookingItemParams{
		BookingID: booking.ID,
		ItemName:  "Abhishekam Laddu",
		Price:     fee,
		Quantity:  1,
	})
	if err != nil {
		t.Fatalf("CreateBookingItem failed: %v", err)
	}
	t.Logf("Created booking item with ID: %s", item.ID)

	// 3. Create a prasadam order
	order, err := queries.CreatePrasadamOrder(ctx, CreatePrasadamOrderParams{
		BookingID:            pgtype.UUID{Bytes: booking.ID, Valid: true},
		UserID:               testUser,
		ShippingName:         "John Doe",
		ShippingPhone:        "1234567890",
		ShippingAddressLine1: "123 Test St",
		ShippingCity:         "Test City",
		ShippingState:        "Test State",
		ShippingPincode:      "123456",
		FlatFee:              zero,
		Status:               "PENDING",
	})
	if err != nil {
		t.Fatalf("CreatePrasadamOrder failed: %v", err)
	}
	t.Logf("Created prasadam order with ID: %s", order.ID)

	// 4. Retrieve booking
	fetchedBooking, err := queries.GetBookingByID(ctx, booking.ID)
	if err != nil {
		t.Fatalf("GetBookingByID failed: %v", err)
	}
	if fetchedBooking.UserID != testUser {
		t.Errorf("Expected UserID to be %s, got %s", testUser, fetchedBooking.UserID)
	}

	// 5. Update booking status
	updatedBooking, err := queries.UpdateBookingStatus(ctx, UpdateBookingStatusParams{
		ID:     booking.ID,
		Status: "CONFIRMED",
	})
	if err != nil {
		t.Fatalf("UpdateBookingStatus failed: %v", err)
	}
	if updatedBooking.Status != "CONFIRMED" {
		t.Errorf("Expected Status to be CONFIRMED, got %s", updatedBooking.Status)
	}

	// 6. List bookings for user
	bookingsList, err := queries.ListBookingsByUserID(ctx, testUser)
	if err != nil {
		t.Fatalf("ListBookingsByUserID failed: %v", err)
	}
	if len(bookingsList) == 0 {
		t.Error("Expected at least 1 booking, got 0")
	}

	t.Log("All database operations tested successfully!")
}
