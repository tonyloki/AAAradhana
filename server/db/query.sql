-- name: CreateBooking :one
INSERT INTO bookings (
    user_id, user_name, user_address, temple_id, temple_name, deity_name, booking_date, booking_time,
    devotee_name, devotee_relationship, devotee_nakshatra, devotee_gothram, has_prasadam_delivery,
    abhishekam_fee, platform_fee, gst, total_amount, status
) VALUES (
    $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16, $17, $18
) RETURNING *;

-- name: ListTemples :many
SELECT * FROM temples ORDER BY name ASC;

-- name: GetTempleByID :one
SELECT * FROM temples WHERE id = $1;

-- name: GetBookingByID :one
SELECT * FROM bookings WHERE id = $1;

-- name: ListBookingsByUserID :many
SELECT * FROM bookings WHERE user_id = $1 ORDER BY created_at DESC;

-- name: UpdateBookingStatus :one
UPDATE bookings
SET status = $2, updated_at = CURRENT_TIMESTAMP
WHERE id = $1
RETURNING *;

-- name: CreateBookingItem :one
INSERT INTO booking_items (
    booking_id, item_name, price, quantity
) VALUES (
    $1, $2, $3, $4
) RETURNING *;

-- name: GetBookingItemsByBookingID :many
SELECT * FROM booking_items WHERE booking_id = $1;

-- name: CreatePrasadamOrder :one
INSERT INTO prasadam_orders (
    booking_id, user_id, shipping_name, shipping_phone, shipping_address_line1,
    shipping_address_line2, shipping_city, shipping_state, shipping_pincode, flat_fee, status
) VALUES (
    $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11
) RETURNING *;

-- name: GetPrasadamOrderByBookingID :one
SELECT * FROM prasadam_orders WHERE booking_id = $1;

-- name: GetPrasadamOrderByID :one
SELECT * FROM prasadam_orders WHERE id = $1;

-- name: ListPrasadamOrdersByUserID :many
SELECT * FROM prasadam_orders WHERE user_id = $1 ORDER BY created_at DESC;

-- name: UpdatePrasadamOrderStatus :one
UPDATE prasadam_orders
SET status = $2, 
    shiprocket_order_id = COALESCE($3, shiprocket_order_id),
    shiprocket_shipment_id = COALESCE($4, shiprocket_shipment_id),
    tracking_number = COALESCE($5, tracking_number),
    tracking_url = COALESCE($6, tracking_url),
    updated_at = CURRENT_TIMESTAMP
WHERE id = $1
RETURNING *;
