extends CanvasLayer

@onready var upg_btn1 = $Upg_Btn
@onready var upg_label1 = $Upg_Label
@onready var upg_btn2 = $Upg_Btn2
@onready var upg_label2 = $Upg_Label2
@onready var upg_btn3 = $Upg_Btn3
@onready var upg_label3 = $Upg_Label3

var u = false

var list_upgrades: Array[String] = [
	"Add +10 HP",
	"Add +10 Speed",
	"Add +10 Damage",
	"Subtract -10 Enemy Damage",
	"Add +50 Damage",
	"Add +50 HP"
]

var current_card: Array[String] = []

func _ready() -> void:
	upg_btn1.pressed.connect(_on_card_pickup.bind(0))
	upg_btn2.pressed.connect(_on_card_pickup.bind(1))
	upg_btn3.pressed.connect(_on_card_pickup.bind(2))
	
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
		"Add +10 HP":
			print("A")
			_trigger_close_upg()
		"Add +10 Speed":
			print("B")
			_trigger_close_upg()
		"Add +10 Damage":
			print("C")
			_trigger_close_upg()
		"Subtract -10 Enemy Damage":
			print("D")
			_trigger_close_upg()
		"Add +50 Damage":
			print("E")
			_trigger_close_upg()
		"Add +50 HP":
			print("F")
			_trigger_close_upg()
			
			
func _trigger_upgrade() -> void:
	if Events.kills >= 5:
		Events.kills = 0
		randomizer_card_upg()
		upg_btn1.visible = true
		upg_btn2.visible = true
		upg_btn3.visible = true
		upg_label1.visible = true
		upg_label2.visible = true
		upg_label3.visible = true
		
		
func _trigger_close_upg() -> void:
		upg_btn1.visible = false
		upg_btn2.visible = false
		upg_btn3.visible = false
		upg_label1.visible = false
		upg_label2.visible = false
		upg_label3.visible = false
	
