class_name WorldManager
extends Node2D

const TILE_SIZE := 32
const WORLD_WIDTH := 20
const WORLD_HEIGHT := 20

func _ready():
	generate_debug_world()

func generate_debug_world():

	for y in range(WORLD_HEIGHT):
		for x in range(WORLD_WIDTH):

			var tile := ColorRect.new()

			tile.size = Vector2(TILE_SIZE, TILE_SIZE)

			tile.position = Vector2(
				x * TILE_SIZE,
				y * TILE_SIZE
			)

			var value = randi() % 4

			match value:

				0:
					tile.color = Color.DEEP_SKY_BLUE

				1:
					tile.color = Color.FOREST_GREEN

				2:
					tile.color = Color.OLIVE_DRAB

				3:
					tile.color = Color.DIM_GRAY

			add_child(tile)
