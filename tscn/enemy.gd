extends Area2D

var hp: int = 10

func take_dmg(amount: int) -> void:
	hp -= amount
	if hp <= 0: 
		queue_free()
