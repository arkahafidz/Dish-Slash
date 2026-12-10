extends Area2D

@onready var knife_2d: Sprite2D = $Weapon_2D
@onready var knife_cb: CollisionShape2D = $Weapon_CB
@onready var pan_2d: Sprite2D = $Weapon_2D2
@onready var pan_cb: CollisionShape2D = $Weapon_CB2
@onready var bigpan_2d: Sprite2D = $Weapon_2D3
@onready var bigpan_cb: CollisionShape2D = $Weapon_CB3
@onready var hit_sfx: AudioStreamPlayer = $"../../../AudioStreamPlayer"

func _ready() -> void:
	Events.change_to_knife.connect(change_to_knife)
	Events.change_to_hammer.connect(change_to_hammer)
	Events.change_to_chainsaw.connect(change_to_chainsaw)

func _on_body_entered(body: Node2D) -> void:
		if body.has_method("take_dmg"):	
			body.take_dmg(Events.player_dmg)
			hit_sfx.play()
	
func change_to_knife() -> void:
	knife_2d.visible = true
	knife_cb.disabled = false
	pan_2d.visible = false
	pan_cb.disabled = true
	bigpan_2d.visible = false
	bigpan_cb.disabled = true

func change_to_hammer() -> void:
	knife_2d.visible = false
	knife_cb.disabled = true
	pan_2d.visible = true
	pan_cb.disabled = false
	bigpan_2d.visible = false
	bigpan_cb.disabled = true

func change_to_chainsaw() -> void:
	knife_2d.visible = false
	knife_cb.disabled = true
	pan_2d.visible = false
	pan_cb.disabled = true
	bigpan_2d.visible = true
	bigpan_cb.disabled = false
