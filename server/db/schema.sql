DROP TABLE IF EXISTS temples CASCADE;

CREATE TABLE IF NOT EXISTS temples (
    id VARCHAR(255) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    deity_name VARCHAR(255) NOT NULL,
    default_abhishekam_fee DECIMAL(10,2) NOT NULL,
    default_platform_fee DECIMAL(10,2) NOT NULL,
    default_gst DECIMAL(10,2) NOT NULL,
    default_prasadam_fee DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE temples ADD COLUMN IF NOT EXISTS deity_name VARCHAR(255) NOT NULL DEFAULT '';
ALTER TABLE temples ADD COLUMN IF NOT EXISTS default_abhishekam_fee DECIMAL(10,2) NOT NULL DEFAULT 0.00;
ALTER TABLE temples ADD COLUMN IF NOT EXISTS default_platform_fee DECIMAL(10,2) NOT NULL DEFAULT 0.00;
ALTER TABLE temples ADD COLUMN IF NOT EXISTS default_gst DECIMAL(10,2) NOT NULL DEFAULT 0.00;
ALTER TABLE temples ADD COLUMN IF NOT EXISTS default_prasadam_fee DECIMAL(10,2) NOT NULL DEFAULT 0.00;

INSERT INTO temples (id, name, deity_name, default_abhishekam_fee, default_platform_fee, default_gst, default_prasadam_fee)
VALUES ('temple_madurai_meenakshi', 'Madurai Meenakshi', 'Meenakshi Amman', 500.00, 50.00, 200.00, 120.00)
ON CONFLICT (id) DO UPDATE SET
    name = EXCLUDED.name,
    deity_name = EXCLUDED.deity_name,
    default_abhishekam_fee = EXCLUDED.default_abhishekam_fee,
    default_platform_fee = EXCLUDED.default_platform_fee,
    default_gst = EXCLUDED.default_gst,
    default_prasadam_fee = EXCLUDED.default_prasadam_fee;

CREATE TABLE IF NOT EXISTS bookings (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id VARCHAR(255) NOT NULL,
    user_name VARCHAR(255) NOT NULL DEFAULT '',
    user_address TEXT NOT NULL DEFAULT '',
    temple_id VARCHAR(255) NOT NULL,
    temple_name VARCHAR(255) NOT NULL,
    deity_name VARCHAR(255) NOT NULL,
    booking_date DATE NOT NULL,
    booking_time VARCHAR(50) NOT NULL,
    devotee_name VARCHAR(255) NOT NULL,
    devotee_relationship VARCHAR(100) NOT NULL DEFAULT 'Self',
    devotee_nakshatra VARCHAR(100) NOT NULL,
    devotee_gothram VARCHAR(100) NOT NULL,
    has_prasadam_delivery BOOLEAN DEFAULT FALSE NOT NULL,
    abhishekam_fee DECIMAL(10,2) NOT NULL,
    platform_fee DECIMAL(10,2) NOT NULL,
    gst DECIMAL(10,2) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING' NOT NULL, -- PENDING, CONFIRMED, CANCELLED
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE bookings ADD COLUMN IF NOT EXISTS devotee_relationship VARCHAR(100) NOT NULL DEFAULT 'Self';
ALTER TABLE bookings ADD COLUMN IF NOT EXISTS user_name VARCHAR(255) NOT NULL DEFAULT '';
ALTER TABLE bookings ADD COLUMN IF NOT EXISTS user_address TEXT NOT NULL DEFAULT '';

CREATE TABLE IF NOT EXISTS booking_items (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    booking_id UUID NOT NULL REFERENCES bookings(id) ON DELETE CASCADE,
    item_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INTEGER DEFAULT 1 NOT NULL
);

CREATE TABLE IF NOT EXISTS prasadam_orders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    booking_id UUID REFERENCES bookings(id) ON DELETE SET NULL,
    user_id VARCHAR(255) NOT NULL,
    shipping_name VARCHAR(255) NOT NULL,
    shipping_phone VARCHAR(50) NOT NULL,
    shipping_address_line1 TEXT NOT NULL,
    shipping_address_line2 TEXT,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100) NOT NULL,
    shipping_pincode VARCHAR(20) NOT NULL,
    flat_fee DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING' NOT NULL, -- PENDING, PACKED, DISPATCHED, DELIVERED, CANCELLED
    shiprocket_order_id VARCHAR(100),
    shiprocket_shipment_id VARCHAR(100),
    tracking_number VARCHAR(100),
    tracking_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);
