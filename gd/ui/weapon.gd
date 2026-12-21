extends CanvasLayer

@onready var choosebtn: Button = $"../MainMenu/ChooseButton"
@onready var chooselayer: CanvasLayer = $"."
@onready var mainmenu: CanvasLayer = $"../MainMenu"
@onready var weapon_btn1: Button = $WeaponScroll/Weapon1/WeaponButton
@onready var weapon_btn2: Button = $WeaponScroll/Weapon2/WeaponButton
@onready var weapon_btn3: Button = $WeaponScroll/Weapon3/WeaponButton
@onready var backbtn: Button = $Back
@onready var moneylabel: Label = $MoneyLabel
@onready var sprite: Sprite2D = $Weapon
@onready var buy_btn: Button = $WeaponBuy
@onready var weapon_info: Label = $WeaponInfo
@onready var asp: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var buy_sfx = preload("res://assets/sfx/universfield-spinning-coin-on-table-352448.mp3")
@onready var fail_sfx = preload("res://assets/sfx/universfield-error-notification-010-206498.mp3")
@onready var knife = preload("res://assets/knife.png")
@onready var pan = preload("res://assets/pan.png")

var selected: int = 0

func _ready() -> void:
	choosebtn.pressed.connect(open_chooseui)
	weapon_btn1.pressed.connect(select_view.bind(1))
	weapon_btn2.pressed.connect(select_view.bind(2))
	weapon_btn3.pressed.connect(select_view.bind(3))
	buy_btn.pressed.connect(buy_rr_equip)
	backbtn.pressed.connect(back)
	
func _process(delta: float) -> void:
	sprite.rotate(0.05)

func open_chooseui() -> void:
	moneylabel.text = str(Events.money)
	chooselayer.visible = true
	mainmenu.visible = false
	Events.play_btn_sfx()
	
func select_view(id: int) -> void:
	Events.play_btn_sfx()
	selected = id
	buy_btn.visible = true
	weapon_info.visible = true
	sprite.visible = true
	if id == 1:
		weapon_info.text = "just normal knife that used in your kitchen.
		DMG: +
		Swing Speed: ++++"
		sprite.texture = knife
		sprite.scale = Vector2(0.5,0.5)
	elif id == 2:
		weapon_info.text = "used for frying burgers and slapping your enemy.
		DMG: +++
		Swing Speed: +++"
		sprite.texture = pan
		sprite.scale = Vector2(1,1)
	elif id == 3: 
		weapon_info.text = "even BIGGER pan.
		DMG: +++++
		Swing Speed: ++"
		sprite.texture = pan
		sprite.scale = Vector2(1.5, 1.5)
	sync_whole_idk()
		
func sync_whole_idk() -> void:
	if selected == 0: 
		buy_btn.visible = false
	elif selected == 1:
		if Events.knife_equipped == true:
			buy_btn.text = "Equipped"
		else:
			buy_btn.text = "Equip"
	elif selected == 2:
		if Events.hammer_equipped == true:
			buy_btn.text = "Equipped"
		elif Events.hammer_bought == true:
			buy_btn.text = "Equip"
		else:
			buy_btn.text = "Buy"
	elif selected == 3:
		if Events.chainsaw_equipped == true:
			buy_btn.text = "Equipped"
		elif Events.chainsaw_bought == true:
			buy_btn.text = "Equip"
		else:
			buy_btn.text = "Buy"
	
func buy_rr_equip() -> void:
	if selected == 2 and Events.hammer_bought == false:
		if Events.money >= Events.hammer_cost:
			asp.stream = buy_sfx
			asp.play()
			Events.money -= Events.hammer_cost
			Events.hammer_bought = true
			Savemanager.save_g()
		else:
			asp.stream = fail_sfx
			asp.play()
	elif selected == 3 and Events.chainsaw_bought == false:
		if Events.money >= Events.chainsaw_cost:
			asp.stream = buy_sfx
			asp.play()
			Events.money -= Events.chainsaw_cost
			Events.chainsaw_bought = true
			Savemanager.save_g()
		else:
			asp.stream = fail_sfx
			asp.play()
			
	if selected == 1 and Events.knife_bought == true:
		Events.knife_equipped = true
		Events.hammer_equipped = false
		Events.chainsaw_equipped = false
		Savemanager.save_g()
	elif selected == 2 and Events.hammer_bought == true:
		Events.knife_equipped = false
		Events.hammer_equipped = true
		Events.chainsaw_equipped = false
		Savemanager.save_g()
	elif selected == 3 and Events.chainsaw_bought == true:
		Events.knife_equipped = false
		Events.hammer_equipped = false
		Events.chainsaw_equipped = true
		Savemanager.save_g()
		
	moneylabel.text = str(Events.money)
	sync_whole_idk()
	Events.check_weapon()
	
func back() -> void:
	chooselayer.visible = false
	mainmenu.visible = true
	weapon_info.visible = false
	buy_btn.visible = false
	Events.check_weapon()
	Events.play_btn_sfx()
