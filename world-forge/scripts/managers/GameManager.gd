class_name GameManager
extends Node

var simulation_clock
var world_state

func _ready():
	print("=== WorldForge Engine Initialized ===")

	# Create the world's persistent data
	world_state = WorldState.new()
	var rng := RandomNumberGenerator.new()
	rng.randomize()

	world_state.world_name = "WorldForge Test World"
	world_state.world_seed = rng.randi()

	# Create the simulation clock
	simulation_clock = preload("res://scripts/managers/SimulationClock.gd").new()
	add_child(simulation_clock)

	simulation_clock.tick.connect(_on_simulation_tick)
	
	var terrain_generator := TerrainGenerator.new()
	
	world_state.terrain_data = terrain_generator.generate(100, 100)

func _on_simulation_tick(tick_number):
	world_state.current_tick = tick_number
