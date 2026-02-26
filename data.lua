-- ExoskeletonPro mod for Factorio 1.1
local exoskeleton_pro_item = table.deepcopy(data.raw["item"]["exoskeleton-equipment"])
exoskeleton_pro_item.name = "exoskeleton-pro-equipment"
exoskeleton_pro_item.icon = "__ExoskeletonPro__/graphics/exoskeleton-pro.png"
exoskeleton_pro_item.icon_size = 1024 -- generate_image usually produces large images
exoskeleton_pro_item.placed_as_equipment_result = "exoskeleton-pro-equipment"
exoskeleton_pro_item.order = "g[exoskeleton-pro]"

local exoskeleton_pro_equipment = table.deepcopy(data.raw["movement-bonus-equipment"]["exoskeleton-equipment"])
exoskeleton_pro_equipment.name = "exoskeleton-pro-equipment"
exoskeleton_pro_equipment.icon = "__ExoskeletonPro__/graphics/exoskeleton-pro.png"
exoskeleton_pro_equipment.icon_size = 1024
exoskeleton_pro_equipment.movement_bonus = 0.3 * 10
exoskeleton_pro_equipment.energy_consumption = "2000kW"
exoskeleton_pro_equipment.energy_source.buffer_capacity = "560kJ"

local exoskeleton_pro_recipe = {
    type = "recipe",
    name = "exoskeleton-pro-equipment",
    enabled = false,
    ingredients = {
        {"exoskeleton-equipment", 10}
    },
    result = "exoskeleton-pro-equipment"
}

data:extend({exoskeleton_pro_item, exoskeleton_pro_equipment, exoskeleton_pro_recipe})

-- Add to technology
if data.raw.technology["exoskeleton-equipment"] then
    table.insert(data.raw.technology["exoskeleton-equipment"].effects, {
        type = "unlock-recipe",
        recipe = "exoskeleton-pro-equipment"
    })
end
