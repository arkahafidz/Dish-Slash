extends Area2D

@export var dmg: int = 5

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
		if body.has_method("take_dmg"):
			body.take_dmg(dmg)
