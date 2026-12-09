extends CanvasLayer

@onready var choosebtn: Button = $"../MainMenu/ChooseButton"
@onready var chooselayer: CanvasLayer = $"."
@onready var mainmenu: CanvasLayer = $"../MainMenu"
@onready var weapon_btn1: Button = $WeaponScroll/Weapon1/WeaponButton
@onready var weapon_btn2: Button = $WeaponScroll/Weapon2/WeaponButton
@onready var weapon_btn3: Button = $WeaponScroll/Weapon3/WeaponButton
@onready var backbtn: Button = $Back
@onready var moneylabel: Label = $MoneyLabel

func _ready() -> void:
	recheck_value()
	choosebtn.pressed.connect(open_chooseui)
	weapon_btn1.pressed.connect(equip_knife)
	weapon_btn2.pressed.connect(buy_hammer)
	weapon_btn2.pressed.connect(equip_hammer)
	weapon_btn3.pressed.connect(buy_chainsaw)
	weapon_btn3.pressed.connect(equip_chainsaw)
	backbtn.pressed.connect(back)
	
func open_chooseui() -> void:
	moneylabel.text = "Coins: " + str(Events.money)
	chooselayer.visible = true
	mainmenu.visible = false
	
func buy_hammer() -> void:
	if Events.money >= Events.hammer_cost and Events.hammer_bought == false:
		Events.money -= Events.hammer_cost
		moneylabel.text = "Coins: " + str(Events.money)
		weapon_btn1.text = "Equip"
		weapon_btn2.text = "Equipped"
		Events.hammer_bought = true
		Events.hammer_equipped = true
		Events.knife_equipped = false
		Events.chainsaw_equipped = false
		Events.check_weapon()
	
	if Events.chainsaw_bought == true:
		weapon_btn3.text = "Equip"

func buy_chainsaw() -> void:
	if Events.money >= Events.chainsaw_cost and Events.chainsaw_bought == false:
		Events.money -= Events.chainsaw_cost
		moneylabel.text = "Coins: " + str(Events.money)
		weapon_btn1.text = "Equip"
		weapon_btn3.text = "Equipped"
		Events.chainsaw_bought = true
		Events.hammer_equipped = false
		Events.knife_equipped = false
		Events.chainsaw_equipped = true
		Events.check_weapon()
		
	if Events.hammer_bought == true:
		weapon_btn2.text = "Equip"
	
func equip_hammer() -> void:
	if Events.hammer_bought == true:
		weapon_btn1.text = "Equip"
		weapon_btn2.text = "Equipped"
		Events.knife_equipped = false
		Events.hammer_equipped = true
		Events.chainsaw_equipped = false
		Events.check_weapon()
		
	if Events.chainsaw_bought == true:
		weapon_btn3.text = "Equip"
	
func equip_chainsaw() -> void:
	if Events.chainsaw_bought == true:
		weapon_btn1.text = "Equip"
		weapon_btn3.text = "Equipped"
		Events.knife_equipped = false
		Events.hammer_equipped = false
		Events.chainsaw_equipped = true
		Events.check_weapon()

	if Events.hammer_bought == true:
		weapon_btn2.text = "Equip"
	
func equip_knife() -> void:
	weapon_btn1.text = "Equipped"
	Events.knife_equipped = true
	Events.hammer_equipped = false
	Events.chainsaw_equipped = false
	Events.check_weapon()
	
	if Events.hammer_bought == true:
		weapon_btn2.text = "Equip"
	
	if Events.chainsaw_bought == true:
		weapon_btn3.text = "Equip"
	
func back() -> void:
	chooselayer.visible = false
	mainmenu.visible = true
	
func recheck_value() -> void:
	if Events.knife_equipped == true:
		weapon_btn1.text = "Equipped"
	if Events.hammer_bought == true:
		weapon_btn2.text = "Equip"
		if Events.hammer_equipped == true:
			weapon_btn2.text = "Equipped"
	if Events.chainsaw_bought == true:
		weapon_btn3.text = "Equip"
		if Events.chainsaw_equipped == true:
			weapon_btn3.text = "Equipped"
