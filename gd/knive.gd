extends Area2D


@onready var killslabel: Label = $"../../../StatusUI/KillsLabel"

func _ready() -> void:
	Events.enemy_killed.connect(_on_enemy_killed)
	body_entered.connect(_on_body_entered)
	update_ui_kills()

func _on_body_entered(body: Node2D) -> void:
		if body.has_method("take_dmg"):
			body.take_dmg(Events.player_dmg)

func _on_enemy_killed() -> void:
	update_ui_kills()
	
func update_ui_kills() -> void:
	killslabel.text = "Score: " + str(Events.kills)
