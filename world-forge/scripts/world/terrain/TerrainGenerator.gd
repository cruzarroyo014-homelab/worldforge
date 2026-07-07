class_name TerrainGenerator
extends RefCounted

func generate(width: int, height: int) -> Array:

	var world: Array = []

	for y in range(height):

		var row: Array = []

		for x in range(width):

			var tile := TerrainTile.new()

			tile.x = x
			tile.y = y

			tile.terrain = TerrainType.Type.GRASS

			row.append(tile)

		world.append(row)

	return world
