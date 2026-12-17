local util = require("__aai-industry__.data-util")

-- Basic Chemistry Mod Settings
local bc_settings = require ("bc-settings")


-- Chemistry tech requires "burner-mechanics"
data.raw.technology["bc-basic-chemistry"].prerequisites = {"burner-mechanics"}
-- Chemistry tech triggers with burner-offshore-pump
data.raw.technology["bc-basic-chemistry"].research_trigger.item = "burner-offshore-pump"
-- Burner tech unlocks burner-offshore-pump
util.tech_lock_recipes(
	"burner-mechanics", {
		"pipe",
		"burner-offshore-pump"
	}
)
if bc_settings.bc_syngas_ing_lqd then
	util.tech_lock_recipes(
		"bc-basic-chemistry", {
			"boiler"
		}
	)
end
