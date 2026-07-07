class_name GameManager
extends Node

var simulation_clock
var world_state

func _ready():
	print("=== WorldForge Engine Initialized ===")

	# Create the world's persistent data
	var WorldStateScript = preload("res://scripts/world/WorldState.gd")
	world_state = WorldStateScript.new()
	world_state.world_name = "WorldForge Test World"
	world_state.world_seed = randi()

	var rng := RandomNumberGenerator.new()
	rng.randomize()

	world_state.world_name = "WorldForge Test World"
	world_state.world_seed = rng.randi()

	# Create the simulation clock
	simulation_clock = preload("res://scripts/managers/SimulationClock.gd").new()
	add_child(simulation_clock)

	simulation_clock.tick.connect(_on_simulation_tick)

func _on_simulation_tick(tick_number):
	world_state.current_tick = tick_number
