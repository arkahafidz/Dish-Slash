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
@onready var deal_label: Label = $DealLabel
@onready var hit_particles: CPUParticles2D = $HitParticles

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")
	match_enemy_type()

func _physics_process(delta: float) -> void:
	cooldown -= delta

	if cooldown <= 0.0 and Events.game_running == true and dead != true:
		for i in get_slide_collision_count():
			var colliderr = get_slide_collision(i).get_collider()
			if colliderr != null and colliderr.has_method("take_dmg_plr"):
				colliderr.take_dmg_plr(_enemy_damage)
				cooldown = 1
				break

	if Events.game_running == true and dead != true:
		if player == null:
			return
		var dir: Vector2 = global_position.direction_to(player.global_position)
		velocity = dir * _enemy_walkspeed
		move_and_slide()

		if abs(dir.x) >= 0.05:
			sprite2d.scale.x = -1.0 if dir.x > 0.0 else 1.0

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
	Events.enemy_being_hit.emit()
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
	hit_particles.emitting = true
	
	var dup_deal_label = deal_label.duplicate()
	deal_label.get_parent().add_child(dup_deal_label)
	var current_x = dup_deal_label.position.x
	var current_y = dup_deal_label.position.y
	dup_deal_label.position = Vector2(current_x + randf_range(-10, 10), current_y + randf_range(-50, 50))
	dup_deal_label.text = "-" + str(amount)
	var tween_txt = create_tween()
	var tween_twin = create_tween()
	tween_txt.tween_property(dup_deal_label, "position:y", current_y - 100, 0.5)
	tween_twin.tween_property(dup_deal_label, "modulate:a", float(0), 0.5)
	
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
		Events.enemy_remaining -= 1
		Events.enemy_remaining_triggered.emit()
		Events.nwp.emit()
		Events.update_upg_progress.emit()
		var coins_new = coins_scene.instantiate()
		coins_new.global_position = global_position
		get_tree().current_scene.add_child.call_deferred(coins_new)
		
		if randf() < 0.2:
			var powerup_new = powerup_scene.instantiate()
			powerup_new.global_position = global_position
			get_tree().current_scene.add_child.call_deferred(powerup_new)
			Events.item_drop_enemy.emit()
			
		if enemy_type == Type.Normal:
			Events.cheese_eliminated += 1
		elif enemy_type == Type.Runner:
			Events.croissant_eliminated += 1
		elif enemy_type == Type.Tank:
			Events.burger_eliminated += 1
		
		queue_free()
