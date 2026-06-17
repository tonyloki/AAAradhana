package utils

import (
	"fmt"
	"math/big"
	"time"

	"github.com/google/uuid"
	"github.com/jackc/pgx/v5/pgtype"
)

// FloatToNumeric converts a float64 to pgtype.Numeric
func FloatToNumeric(val float64) pgtype.Numeric {
	var num pgtype.Numeric
	_ = num.Scan(fmt.Sprintf("%.2f", val))
	return num
}

// NumericToFloat converts pgtype.Numeric to float64
func NumericToFloat(num pgtype.Numeric) float64 {
	if !num.Valid || num.Int == nil {
		return 0.0
	}
	f, _ := new(big.Float).SetInt(num.Int).Float64()
	if num.Exp < 0 {
		for i := 0; i < int(-num.Exp); i++ {
			f /= 10
		}
	} else if num.Exp > 0 {
		for i := 0; i < int(num.Exp); i++ {
			f *= 10
		}
	}
	return f
}

// StringToDate converts string ("YYYY-MM-DD") to pgtype.Date
func StringToDate(val string) pgtype.Date {
	t, err := time.Parse("2006-01-02", val)
	if err != nil {
		return pgtype.Date{Valid: false}
	}
	return pgtype.Date{Time: t, Valid: true}
}

// DateToString converts pgtype.Date to string ("YYYY-MM-DD")
func DateToString(d pgtype.Date) string {
	if !d.Valid {
		return ""
	}
	return d.Time.Format("2006-01-02")
}

// ToText converts string to pgtype.Text
func ToText(val string) pgtype.Text {
	return pgtype.Text{String: val, Valid: val != ""}
}

// FromText converts pgtype.Text to string
func FromText(t pgtype.Text) string {
	if !t.Valid {
		return ""
	}
	return t.String
}

// ToUUID converts uuid.UUID to pgtype.UUID
func ToUUID(id uuid.UUID) pgtype.UUID {
	return pgtype.UUID{Bytes: [16]byte(id), Valid: true}
}

// FromUUID converts pgtype.UUID to uuid.UUID
func FromUUID(pgId pgtype.UUID) uuid.UUID {
	if !pgId.Valid {
		return uuid.Nil
	}
	return uuid.UUID(pgId.Bytes)
}
