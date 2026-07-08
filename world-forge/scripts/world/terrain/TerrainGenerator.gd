class_name TerrainGenerator
extends RefCounted

var noise := FastNoiseLite.new()

func _init():
	
	noise.seed = randi()
	noise.frequency = 0.04
	noise.fractal_octaves = 4

func generate(width: int, height: int) -> Array:

	var world: Array = []

	for y in range(height):

		var row: Array = []

		for x in range(width):

			var tile := TerrainTile.new()

			tile.x = x
			tile.y = y

			var h = noise.get_noise_2d(x, y)

			if h < -0.2:
				tile.terrain = TerrainType.Type.WATER

			elif h < 0.15:
				tile.terrain = TerrainType.Type.GRASS

			elif h < 0.45:
				tile.terrain = TerrainType.Type.FOREST

			else:
				tile.terrain = TerrainType.Type.MOUNTAINS
			match tile.terrain:

				TerrainType.Type.GRASS:
					tile.fertility = randf_range(0.5, 1.0)

				TerrainType.Type.FOREST:
					tile.has_trees = true
					tile.fertility = randf_range(0.4, 0.8)

				TerrainType.Type.MOUNTAINS:
					tile.has_stone = true

					if randf() < 0.2:
						tile.has_iron = true

			row.append(tile)

		world.append(row)
		var _forest_count := 0
		var _stone_count := 0 
		var _iron_count := 0
		for world_row in world:
			for tile in world_row:
				if tile.has_trees:
					_forest_count += 1
				if tile.has_stone:
					_stone_count += 1
				if tile.has_iron:
					_iron_count += 1

		print("Trees:", _forest_count)
		print("Stone:", _stone_count)
		print("Iron:", _iron_count)
	return world
