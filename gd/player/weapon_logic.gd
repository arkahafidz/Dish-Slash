extends Area2D

@onready var knife_2d: Sprite2D = $Sprite2D

func _ready() -> void:
	Events.change_to_knife.connect(change_to_knife)
	Events.change_to_hammer.connect(change_to_hammer)
	Events.change_to_chainsaw.connect(change_to_chainsaw)

func _on_body_entered(body: Node2D) -> void:
		if body.has_method("take_dmg"):	
			body.take_dmg(Events.player_dmg)
	
func change_to_knife() -> void:
	knife_2d.modulate = Color.WHITE

func change_to_hammer() -> void:
	knife_2d.modulate = Color.RED

func change_to_chainsaw() -> void:
	knife_2d.modulate = Color.BLUE
