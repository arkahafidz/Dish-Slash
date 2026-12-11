extends CharacterBody2D

enum Type { Normal, Runner, Tank}	
@export var enemy_type: Type = Type.Normal
var _enemy_hp: int
var _enemy_walkspeed: int
var _enemy_basewalkspeed: int
var _enemy_damage: int = Events.enemy_dmg
var cooldown: float = 0.0
var dead = false

@export var player: Node2D
@export var coins_scene: PackedScene
@export var powerup_scene: PackedScene

@onready var health_bar: ProgressBar = $HealthBar
@onready var sprite2d: Node2D = $Node2D

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")
	match_enemy_type()

func _physics_process(delta: float) -> void:
	cooldown -= delta
	if Events.game_running == true and dead != true:
		if player == null:
			return
		var dir: Vector2 = global_position.direction_to(player.global_position)
		velocity = dir * _enemy_walkspeed
		move_and_slide()

		if abs(dir.x) >= 0.05:
			sprite2d.scale.x = -1.0 if dir.x > 0.0 else 1.0
		
	if cooldown <= 0.0 and Events.game_running == true and dead != true:
		for i in get_slide_collision_count():
			var colliderr = get_slide_collision(i).get_collider()
			if colliderr != null and colliderr.has_method("take_dmg_plr"):
				colliderr.take_dmg_plr(_enemy_damage)
				cooldown = 2
				break

func match_enemy_type() -> void:
		match enemy_type:
			Type.Normal: 
				_enemy_hp = Events.enemy_hp
				_enemy_walkspeed = Events.enemy_walkspeed
				_enemy_damage = Events.enemy_dmg
				health_bar.max_value = Events.enemy_hp
				health_bar.value = Events.enemy_hp
			Type.Runner:
				_enemy_hp = Events.enemy_runner_hp
				_enemy_walkspeed = Events.enemy_runner_walkspeed
				_enemy_damage = Events.enemy_runner_dmg
				health_bar.max_value = Events.enemy_runner_hp
				health_bar.value = Events.enemy_runner_hp
			Type.Tank:
				_enemy_hp = Events.enemy_tank_hp
				_enemy_walkspeed = Events.enemy_tank_walkspeed
				_enemy_damage = Events.enemy_tank_dmg	
				health_bar.max_value = Events.enemy_tank_hp
				health_bar.value = Events.enemy_tank_hp
				
		_enemy_basewalkspeed = _enemy_walkspeed

func take_dmg(amount: int) -> void:	
	_enemy_hp -= amount
	health_bar.value -= amount
	modulate = Color.RED
	var tween_modulate = create_tween()
	var tween_knockback = create_tween()
	var tween_healthbar = create_tween()
	tween_knockback.set_parallel(true)
	tween_modulate.tween_property(self, "modulate", Color.WHITE, 0.15)
	var _tween_position = global_position + global_position.direction_to(player.global_position) * -50
	tween_knockback.tween_property(self, "global_position", _tween_position, 0.1)
	_enemy_walkspeed = 0
	tween_knockback.tween_property(self, "_enemy_walkspeed", _enemy_basewalkspeed, 1)
	tween_healthbar.tween_property(health_bar, "value", _enemy_hp, 0.1)
	if _enemy_hp <= 0 and dead == false: 
		tween_modulate.kill()
		dead = true
		_enemy_walkspeed = 0
		modulate = Color.RED
		sprite2d.visible = false
		await get_tree().create_timer(0.05).timeout
		sprite2d.visible = true
		await get_tree().create_timer(0.05).timeout
		sprite2d.visible = false
		await get_tree().create_timer(0.05).timeout
		sprite2d.visible = true
		await get_tree().create_timer(0.05).timeout
		sprite2d.visible = false
		await get_tree().create_timer(0.05).timeout
		sprite2d.visible = true
		await get_tree().create_timer(0.05).timeout
		sprite2d.visible = false
		await get_tree().create_timer(0.05).timeout
		sprite2d.visible = true
		await get_tree().create_timer(0.05).timeout
		sprite2d.visible = false

		tween_knockback.kill()
		
		Events.add_kills()
		Events.nwp.emit()
		var coins_new = coins_scene.instantiate()
		coins_new.global_position = global_position
		get_tree().current_scene.add_child.call_deferred(coins_new)
		
		if randf() < 0.2:
			var powerup_new = powerup_scene.instantiate()
			powerup_new.global_position = global_position
			get_tree().current_scene.add_child.call_deferred(powerup_new)
			Events.item_drop_enemy.emit()
		queue_free()
