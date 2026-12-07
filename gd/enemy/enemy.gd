extends CharacterBody2D

enum Type { Normal, Runner, Tank}	
@export var enemy_type: Type = Type.Normal
var _enemy_hp: int = Events.enemy_hp
var _enemy_walkspeed: int = Events.enemy_walkspeed
var _enemy_damage: int = Events.enemy_dmg
var cooldown: float = 0.0

var player: Node2D
@export var coins_scene: PackedScene
@export var powerup_scene: PackedScene

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")
	match enemy_type:
		Type.Normal: 
			_enemy_hp = Events.enemy_hp
			_enemy_walkspeed = Events.enemy_walkspeed
			_enemy_damage = Events.enemy_dmg
		Type.Runner:
			_enemy_hp = Events.enemy_runner_hp
			_enemy_walkspeed = Events.enemy_runner_walkspeed
			_enemy_damage = Events.enemy_runner_dmg
		Type.Tank:
			_enemy_hp = Events.enemy_tank_hp
			_enemy_walkspeed = Events.enemy_tank_walkspeed
			_enemy_damage = Events.enemy_tank_dmg

func _physics_process(delta: float) -> void:
	cooldown -= delta
	if Events.game_running == true:
		if player == null:
			return
		var dir: Vector2 = global_position.direction_to(player.global_position)
		velocity = dir * _enemy_walkspeed
		move_and_slide()
		
	if cooldown <= 0.0 and Events.game_running == true:
		for i in get_slide_collision_count():
			var colliderr = get_slide_collision(i).get_collider()
			if colliderr != null and colliderr.has_method("take_dmg_plr"):
				colliderr.take_dmg_plr(_enemy_damage)
				cooldown = 5
				break

func take_dmg(amount: int) -> void:
	modulate = Color.RED
	var tween = create_tween()
	var dead = false
	tween.tween_property(self, "modulate", Color.WHITE, 0.15)
	_enemy_hp -= amount
	position += global_position.direction_to(player.global_position) * -50
	if _enemy_hp <= 0 and dead == false: 
		dead = true
		var coins_new = coins_scene.instantiate()
		coins_new.global_position = global_position
		get_tree().current_scene.add_child(coins_new)
		
		if randf() < 0.2:
			var powerup_new = powerup_scene.instantiate()
			powerup_new.global_position = global_position
			get_tree().current_scene.add_child(powerup_new)
			Events.item_drop_enemy.emit()
		queue_free()
