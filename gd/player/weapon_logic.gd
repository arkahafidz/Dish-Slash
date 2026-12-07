extends Area2D


@onready var killslabel: Label = $"../../../StatusUI/KillsLabel"
@onready var knife_2d: Sprite2D = $Sprite2D

func _ready() -> void:
	Events.enemy_killed.connect(_on_enemy_killed)
	body_entered.connect(_on_body_entered)
	update_ui_kills()
	Events.change_to_knife.connect(change_to_knife)
	Events.change_to_hammer.connect(change_to_hammer)
	Events.change_to_chainsaw.connect(change_to_chainsaw)

func _on_body_entered(body: Node2D) -> void:
		if body.has_method("take_dmg"):
			body.take_dmg(Events.player_dmg)

func _on_enemy_killed() -> void:
	update_ui_kills()
	
func update_ui_kills() -> void:
	killslabel.text = "Score: " + str(Events.kills)
	
func change_to_knife() -> void:
	knife_2d.modulate = Color.WHITE

func change_to_hammer() -> void:
	knife_2d.modulate = Color.RED

func change_to_chainsaw() -> void:
	knife_2d.modulate = Color.BLUE
