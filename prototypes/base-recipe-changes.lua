-- Basic Chemistry Mod Settings
local bc_settings = require ("bc-settings")

-- Add syn-gas to plastic.
if bc_settings.bc_fc_plastic_bar > 0 and bc_settings.bc_syn_gas_plastic_bar then
	table.insert(data.raw["recipe"]["plastic-bar"].ingredients, {type="fluid", name="bc-syn-gas", amount=bc_settings.bc_fc_plastic_bar})
end
-- Add synthetic-plate to various stock recipes.
if bc_settings.bc_fc_electronic_circuit > 0 then
	table.insert(data.raw["recipe"]["electronic-circuit"].ingredients, {type="item", name="bc-synthetic-plate", amount=bc_settings.bc_fc_electronic_circuit})
end
if bc_settings.bc_fc_battery > 0 then
	table.insert(data.raw["recipe"]["battery"].ingredients, {type="item", name="bc-synthetic-plate", amount=bc_settings.bc_fc_battery})
end
if bc_settings.bc_fc_transport_belt > 0 then
	table.insert(data.raw["recipe"]["transport-belt"].ingredients, {type="item", name="bc-synthetic-plate", amount=bc_settings.bc_fc_transport_belt})
end
if bc_settings.bc_fc_splitter > 0 then
	table.insert(data.raw["recipe"]["splitter"].ingredients, {type="item", name="bc-synthetic-plate", amount=bc_settings.bc_fc_splitter})
end
if bc_settings.bc_fc_inserter > 0 then
	table.insert(data.raw["recipe"]["inserter"].ingredients, {type="item", name="bc-synthetic-plate", amount=bc_settings.bc_fc_inserter})
end
-- Add synthetic-plate only without AAI. (With AAI small-iron-pole; See compat/aai-industry.lua)
if bc_settings.bc_fc_medium_electric_pole > 0 and not mods["aai-industry"] then
	table.insert(data.raw["recipe"]["medium-electric-pole"].ingredients, {type="item", name="bc-synthetic-plate", amount=bc_settings.bc_fc_medium_electric_pole})
end
if bc_settings.bc_fc_big_electric_pole > 0 then
	table.insert(data.raw["recipe"]["big-electric-pole"].ingredients, {type="item", name="bc-synthetic-plate", amount=bc_settings.bc_fc_big_electric_pole})
end
if bc_settings.bc_fc_rail > 0 then
	table.insert(data.raw["recipe"]["rail"].ingredients, {type="item", name="bc-synthetic-plate", amount=bc_settings.bc_fc_rail})
end
if bc_settings.bc_fc_assembling_machine_1 > 0 then
	table.insert(data.raw["recipe"]["assembling-machine-1"].ingredients, {type="item", name="bc-synthetic-plate", amount=bc_settings.bc_fc_assembling_machine_1})
end
--	Icons
if bc_settings.bc_petroleum_gas_icon ~= "stock" then
	data.raw.fluid["petroleum-gas"].icon = bc_settings.bc_petroleum_gas_icon_path
	if bc_settings.bc_fc_overwrite_stock_oil_recipe_icons then
		data.raw.recipe["solid-fuel-from-petroleum-gas"].icon = nil
		data.raw.recipe["solid-fuel-from-petroleum-gas"].icons =
		{
			{icon="__base__/graphics/icons/solid-fuel.png"},
			{icon=bc_settings.bc_petroleum_gas_icon_path, scale=0.25*bc_settings.bc_petroleum_gas_icon_scale, shift={-8, -8}, draw_background=true, floating=true},
		}
		data.raw.recipe["basic-oil-processing"].icon = nil
		data.raw.recipe["basic-oil-processing"].icons =
		{
			{icon="__basic-chemistry__/graphics/icons/empty.png"},
			{icon=bc_settings.bc_petroleum_gas_icon_path, scale=0.375, shift={0, 8}, draw_background=true, floating=true},--*bc_settings.bc_petroleum_gas_icon_scale
			{icon="__base__/graphics/icons/fluid/crude-oil.png", shift={0, -6.5}, scale=0.296875, draw_background=true, floating=true},
		}
		data.raw.recipe["advanced-oil-processing"].icon = nil
		data.raw.recipe["advanced-oil-processing"].icons =
		{
			{icon="__basic-chemistry__/graphics/icons/empty.png"},
			{icon="__base__/graphics/icons/fluid/water.png", scale=0.234375, shift={-8/2, -17/2}, draw_background=true, floating=true},
			{icon="__base__/graphics/icons/fluid/crude-oil.png", scale=0.234375, shift={9/2, -17/2}, draw_background=true, floating=true},
			{icon="__base__/graphics/icons/fluid/heavy-oil.png", scale=0.234375, shift={-23/2, 15/2}, draw_background=true, floating=true},
			{icon=bc_settings.bc_petroleum_gas_icon_path, scale=0.296875, shift={0, 8}, draw_background=true, floating=true},
			{icon="__base__/graphics/icons/fluid/light-oil.png", scale=0.234375, shift={23/2, 15/2}, draw_background=true, floating=true}
		}
		data.raw.recipe["light-oil-cracking"].icon = nil
		data.raw.recipe["light-oil-cracking"].icons =
		{
			{icon="__basic-chemistry__/graphics/icons/empty.png"},
			{icon=bc_settings.bc_petroleum_gas_icon_path, scale=0.25, shift={-17/2, 19/2}, draw_background=true, floating=true},
			{icon=bc_settings.bc_petroleum_gas_icon_path, scale=0.25, shift={17/2, 19/2}, draw_background=true, floating=true},
			{icon="__base__/graphics/icons/fluid/light-oil.png", scale=0.328125, shift={0, -9/2}, draw_background=true, floating=true}
		}
	end
end
-- 	local tmp_bopcopy = table.deepcopy(data.raw["recipe"]["basic-oil-processing"])
-- 	tmp_bopcopy.name = "basic-oil-processing-copy"
-- 	tmp_bopcopy.icon = nil
-- 	tmp_bopcopy.icons = {
-- 				{icon="__basic-chemistry__/graphics/icons/empty.png"},
-- 				{icon=bc_settings.bc_petroleum_gas_icon_path, scale=0.375, shift={0, 8}, draw_background=true, floating=true},--*bc_settings.bc_petroleum_gas_icon_scale
-- 				{icon="__base__/graphics/icons/fluid/crude-oil.png", shift={0, -6.5}, scale=0.296875, draw_background=true, floating=true},
-- 			}
-- 	tmp_bopcopy.enabled = true--	CHANGE ME!!!!!!!
-- 	data:extend({ tmp_bopcopy })
-- 	local tmp_aopcopy = table.deepcopy(data.raw["recipe"]["advanced-oil-processing"])
-- 	tmp_aopcopy.name = "advanced-oil-processing-copy"
-- 	tmp_aopcopy.icon = nil
-- 	tmp_aopcopy.icons = {
-- 				{icon="__basic-chemistry__/graphics/icons/empty.png"},
-- 				{icon="__base__/graphics/icons/fluid/water.png", scale=0.234375, shift={-8/2, -17/2}, draw_background=true, floating=true},
-- 				{icon="__base__/graphics/icons/fluid/crude-oil.png", scale=0.234375, shift={9/2, -17/2}, draw_background=true, floating=true},
-- 				{icon="__base__/graphics/icons/fluid/heavy-oil.png", scale=0.234375, shift={-23/2, 15/2}, draw_background=true, floating=true},
-- 				{icon=bc_settings.bc_petroleum_gas_icon_path, scale=0.296875, shift={0, 8}, draw_background=true, floating=true},
-- 				{icon="__base__/graphics/icons/fluid/light-oil.png", scale=0.234375, shift={23/2, 15/2}, draw_background=true, floating=true}
-- 			}
-- 	tmp_aopcopy.enabled = true--	CHANGE ME!!!!!!!
-- 	data:extend({ tmp_aopcopy })
-- 	local tmp_loccopy = table.deepcopy(data.raw["recipe"]["light-oil-cracking"])
-- 	tmp_loccopy.name = "light-oil-cracking-copy"
-- 	tmp_loccopy.icon = nil
-- 	tmp_loccopy.icons = {
-- 				{icon="__basic-chemistry__/graphics/icons/empty.png"},
-- 				{icon=bc_settings.bc_petroleum_gas_icon_path, scale=0.25, shift={-17/2, 19/2}, draw_background=true, floating=true},
-- 				{icon=bc_settings.bc_petroleum_gas_icon_path, scale=0.25, shift={17/2, 19/2}, draw_background=true, floating=true},
-- 				{icon="__base__/graphics/icons/fluid/light-oil.png", scale=0.328125, shift={0, -9/2}, draw_background=true, floating=true}
-- 			}
-- 	tmp_loccopy.enabled = true--	CHANGE ME!!!!!!!
-- 	data:extend({ tmp_loccopy })
if bc_settings.bc_sulfuric_acid_icon ~= "stock" then
	data.raw.fluid["sulfuric-acid"].icon = bc_settings.bc_sulfuric_acid_icon_path
end

if mods["fdsl"] then
	local frep = require("__fdsl__.lib.recipe")
	if bc_settings.bc_electronic_circuit_ing_iron_plate_remove then
		frep.remove_ingredient("electronic-circuit", "iron-plate")
	end
	if bc_settings.bc_plastic_bar_ing_coal_remove then
		frep.remove_ingredient("plastic-bar", bc_settings.bc_coal_or_crushed)
	end
end
