if not (data.raw["item"] and data.raw["item"]["lumber"]) then return end

-- if there is lumber and with option: add lumber to mini trains
if settings.startup["mtlw-replace-some-steel-with-lumber"].value then
	-- loco: 15/10 to 10/5 steel/lumber
	for i, ingredient in pairs(data.raw.recipe["mini-locomotive"].ingredients) do 
		if ingredient.name == "steel-plate" then
			ingredient.amount = 10
		end
	end
	table.insert(data.raw.recipe["mini-locomotive"].ingredients, {type="item", name="lumber", amount=5})
	
	-- cargo: 10/0 to 5/5 steel/lumber
	for i, ingredient in pairs(data.raw.recipe["mini-cargo-wagon"].ingredients) do 
		if ingredient.name == "steel-plate" then
			ingredient.amount = 5
		end
	end
	table.insert(data.raw.recipe["mini-cargo-wagon"].ingredients, {type="item", name="lumber", amount=5})
	
	-- fluid: 10/0 to 5/5 steel/lumber
	for i, ingredient in pairs(data.raw.recipe["mini-fluid-wagon"].ingredients) do 
		if ingredient.name == "steel-plate" then
			ingredient.amount = 5
		end
	end
	table.insert(data.raw.recipe["mini-fluid-wagon"].ingredients, {type="item", name="lumber", amount=5})
end
