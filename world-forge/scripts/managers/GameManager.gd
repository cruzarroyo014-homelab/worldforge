extends Node

var simulation_clock: Node

func _ready():
	print("WorldForge Engine Initialized")

	simulation_clock = preload("res://scripts/managers/SimulationClock.gd").new()

	add_child(simulation_clock)

	simulation_clock.tick.connect(_on_simulation_tick)

func _on_simulation_tick(tick_number):
	print("GameManager received Tick:", tick_number)
