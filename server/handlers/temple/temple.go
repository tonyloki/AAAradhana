package temple

import (
	"context"

	"aaradhana/config"
	"aaradhana/db"
	"aaradhana/utils"

	"github.com/gofiber/fiber/v2"
)

// ListTemples returns all temples from the database
func ListTemples(c *fiber.Ctx) error {
	ctx := context.Background()
	q := db.New(config.DB)

	dbTemples, err := q.ListTemples(ctx)
	if err != nil {
		return utils.SendError(c, fiber.StatusInternalServerError, "Failed to fetch temples: "+err.Error())
	}

	// We can return the db slice directly or map it. Let's map it.
	var response []map[string]interface{}
	for _, t := range dbTemples {
		response = append(response, map[string]interface{}{
			"id":                     t.ID,
			"name":                   t.Name,
			"deity_name":             t.DeityName,
			"default_abhishekam_fee": utils.NumericToFloat(t.DefaultAbhishekamFee),
			"default_platform_fee":   utils.NumericToFloat(t.DefaultPlatformFee),
			"default_gst":            utils.NumericToFloat(t.DefaultGst),
			"default_prasadam_fee":   utils.NumericToFloat(t.DefaultPrasadamFee),
		})
	}

	return utils.SendSuccess(c, "Temples retrieved successfully", response)
}
