extends CanvasLayer

@onready var upg_ui: CanvasLayer = $"."
@onready var upg_btn1 = $Upg_Btn
@onready var upg_label1 = $Upg_Label
@onready var upg_btn2 = $Upg_Btn2
@onready var upg_label2 = $Upg_Label2
@onready var upg_btn3 = $Upg_Btn3
@onready var upg_label3 = $Upg_Label3
@onready var health_label = $"../StatusUI/HealthLabel"
@onready var upg_progress: ProgressBar = $"../StatusUI/UpgProgress"

var u = false

var list_upgrades: Array[String] = [
	"Add +30 Walkspeed",
	"Add +2 Damage",
	"Add +1 Weapon",
	"Add +2 Swing Speed",
	"Heal +10 HP"
]

var current_card: Array[String] = []

func _ready() -> void:
	upg_btn1.pressed.connect(_on_card_pickup.bind(0))
	upg_btn2.pressed.connect(_on_card_pickup.bind(1))
	upg_btn3.pressed.connect(_on_card_pickup.bind(2))
	Events.update_upg_progress.connect(update_upg_progress)
	
func _process(delta: float) -> void:
	_trigger_upgrade()

func randomizer_card_upg() -> void:
	var i = list_upgrades.duplicate()
	i.shuffle()
	
	current_card = [i[0], i[1], i[2]]
	
	upg_label1.text = current_card[0]
	upg_label2.text = current_card[1]
	upg_label3.text = current_card[2]

func _on_card_pickup(index_card: int) -> void:
	var picked_upgrade = current_card[index_card]
	
	match picked_upgrade: 
		"Add +30 Walkspeed":
			Events.game_running = true
			Events.player_walkspeed_mod += 30
			Events.recalculate_var()
			Events.init_statusui.emit()
			Events.play_btn_sfx()
			_trigger_close_upg()
		"Add +2 Damage":
			Events.game_running = true
			Events.player_dmg_mod += 2
			Events.recalculate_var()
			Events.init_statusui.emit()
			Events.play_btn_sfx()
			_trigger_close_upg()
		"Add +1 Weapon":
			Events.game_running = true
			Events.weapon_count += 1
			Events.recalculate_var()
			Events.trigger_upgrade_knife.emit()
			Events.play_btn_sfx()
			_trigger_close_upg()
			Events.check_weapon()
		"Add +2 Swing Speed":
			Events.game_running = true
			Events.ss_mod += 2
			Events.recalculate_var()
			Events.init_statusui.emit()
			Events.play_btn_sfx()
			_trigger_close_upg()
		"Heal +10 HP":
			Events.game_running = true
			Events.heal_buff()
			Events.recalculate_var()
			Events.health_label_triggered.emit()
			Events.play_btn_sfx()
			_trigger_close_upg()
			
func _trigger_upgrade() -> void:
	if Events.total_kills >= Events.minimum_upgrade:
		Events.minimum_upgrade *= 1.5
		Events.total_kills = 0
		Events.game_running = false
		randomizer_card_upg()
		upg_ui.visible = true
		
func _trigger_close_upg() -> void:
		upg_ui.visible = false
		update_upg_progress()
		
func update_upg_progress() -> void:
	upg_progress.max_value = Events.minimum_upgrade
	var tween = create_tween()
	tween.tween_property(upg_progress, "value", Events.total_kills, 0.25)
	
