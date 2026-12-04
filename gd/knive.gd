extends Area2D

@export var dmg: int = 5
@export var kills: int = 0

@onready var killslabel: Label = $"../../../CanvasLayer/KillsLabel"

func _ready() -> void:
	Events.enemy_killed.connect(_on_enemy_killed)
	body_entered.connect(_on_body_entered)
	update_ui_kills()

func _on_body_entered(body: Node2D) -> void:
		if body.has_method("take_dmg"):
			body.take_dmg(dmg)

func _on_enemy_killed() -> void:
	kills += 1
	update_ui_kills()
	
func update_ui_kills() -> void:
	killslabel.text = "Kills: " + str(kills)
