extends Node

signal tick(simulation_tick: int)

@export var ticks_per_second: float = 2.0

var current_tick: int = 0
var accumulator: float = 0.0

func _process(delta):
	accumulator += delta

	var tick_length = 1.0 / ticks_per_second

	while accumulator >= tick_length:
		accumulator -= tick_length
		current_tick += 1

		print("Simulation Tick:", current_tick)

		tick.emit(current_tick)
