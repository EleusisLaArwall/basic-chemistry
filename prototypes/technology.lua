-- Basic Chemistry Mod Settings
local bc_settings = require ("bc-settings")

data:extend({
	{
		type = "technology",
		name = "bc-basic-chemistry",
		icon = "__basic-chemistry__/graphics/technology/basic-chemistry.png",
		icon_size = 256,
		effects = {
			{
				type="unlock-recipe",
				recipe="bc-chemical-reactor"
			},
			{
				type="unlock-recipe",
				recipe="bc-synthetic-plate"
			}
		},
		research_trigger =
		{
			type = "craft-item",
			item = "offshore-pump"
		},
		prerequisites = {"steam-power"}
	}
})

if bc_settings.bc_fc_syn_gas_from_wood > 0 then
	table.insert(data.raw.technology["bc-basic-chemistry"].effects, 2, {recipe = "bc-syn-gas-from-wood", type = "unlock-recipe"})
end
if not bc_settings.bc_simple_mode then
	table.insert(data.raw.technology["bc-basic-chemistry"].effects, 2, {recipe = "bc-syn-gas", type = "unlock-recipe"})
end

if bc_settings.bc_natural_gas or bc_settings.bc_natural_gas_from_oil then
	data:extend({
		{
			type = "technology",
			name = "bc-basic-gas-processing",
			icon = "__basic-chemistry__/graphics/technology/basic-gas-processing.png",
			icon_size = 256,
			effects = {
				{
					type="unlock-recipe",
					recipe="bc-bas-natural-gas-processing"
				},
				{
					type="unlock-recipe",
					recipe="bc-syn-gas-from-methane-gas"
				},
				{
					type="unlock-recipe",
					recipe="bc-solid-fuel-from-methane-gas"
				}
			},
			prerequisites = {"bc-basic-chemistry", "oil-processing"},
			unit = {
				count = 100,
				ingredients = {
					{"automation-science-pack", 1},
					{"logistic-science-pack", 1}
				},
				time = 30
			}
		},
		{
			type = "technology",
			name = "bc-advanced-gas-processing",
			icon = "__basic-chemistry__/graphics/technology/advanced-gas-processing.png",
			icon_size = 256,
			effects = {
				{
					type="unlock-recipe",
					recipe="bc-adv-natural-gas-processing"
				},
				{
					type="unlock-recipe",
					recipe="bc-petroleum-gas-cracking"
				},
				{
					type="unlock-recipe",
					recipe="bc-petroleum-gas-from-methane-gas"
				}
			},
			prerequisites = {"bc-basic-gas-processing", "chemical-science-pack"},
			unit = {
				count = 100,
				ingredients = {
					{"automation-science-pack", 1},
					{"logistic-science-pack", 1},
					{"chemical-science-pack", 1}
				},
				time = 30
			}
		}
	})
	table.insert(data.raw.technology["oil-processing"].research_trigger.entities, "bc-natural-gas")
end

if bc_settings.bc_natural_gas_from_oil then
	if bc_settings.bc_natural_gas then
		table.insert(data.raw.technology["bc-advanced-gas-processing"].effects, 2, {recipe = "bc-advanced-oil-processing-with-gas", type = "unlock-recipe"})
	else
		table.insert(data.raw.technology["bc-basic-gas-processing"].effects, 2, {recipe = "bc-advanced-oil-processing-with-gas", type = "unlock-recipe"})
	end
end

-- ========== OLD:

-- Without AAI, unlock at start. (For AAI see compat/aai-industry-updates.lua)
-- if not mods["aai-industry"] then
-- 	table.insert(data.raw.technology["electronics"].effects, {recipe = "bc-synthetic-plate", type = "unlock-recipe"})
-- 	table.insert(data.raw.technology["steam-power"].effects, {recipe = "bc-chemical-reactor", type = "unlock-recipe"})
-- 	if not bc_settings.bc_simple_mode then
-- 		table.insert(data.raw.technology["steam-power"].effects, {recipe = "bc-syn-gas", type = "unlock-recipe"})
-- 	end
-- end
--
-- if bc_settings.bc_natural_gas or bc_settings.bc_natural_gas_from_oil then
-- 	table.insert(data.raw.technology["oil-gathering"].effects, {recipe = "bc-bas-natural-gas-processing", type = "unlock-recipe"})
-- 	table.insert(data.raw.technology["oil-gathering"].effects, {recipe = "bc-syn-gas-from-methane-gas", type = "unlock-recipe"})
-- 	table.insert(data.raw.technology["oil-gathering"].effects, {recipe = "bc-solid-fuel-from-methane-gas", type = "unlock-recipe"})
-- 	table.insert(data.raw.technology["advanced-oil-processing"].effects, {recipe = "bc-adv-natural-gas-processing", type = "unlock-recipe"})
-- 	table.insert(data.raw.technology["advanced-oil-processing"].effects, {recipe = "bc-petroleum-gas-cracking", type = "unlock-recipe"})
-- 	if bc_settings.bc_petroleum_gas_from_methane_gas then
-- 		table.insert(data.raw.technology["advanced-oil-processing"].effects, {recipe = "bc-petroleum-gas-from-methane-gas", type = "unlock-recipe"})
-- 	end
-- end
--
-- if bc_settings.bc_natural_gas_from_oil then
-- 	table.insert(data.raw.technology["advanced-oil-processing"].effects, {recipe = "bc-advanced-oil-processing-with-gas", type = "unlock-recipe"})
-- end
--
-- if bc_settings.bc_fc_syn_gas_from_wood > 0 then
-- 	table.insert(data.raw.technology["steam-power"].effects, {recipe = "bc-syn-gas-from-wood", type = "unlock-recipe"})
-- end
