extends Area2D

@onready var player = $".."

func _physics_process(delta: float) -> void:
	if Events.game_running == true:
		for area in get_overlapping_areas():
			if area.is_in_group("drops"):
				area.global_position = area.global_position.move_toward(player.global_position, 250 * delta)
