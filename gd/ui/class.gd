extends CanvasLayer

@onready var choosebtn: Button = $"../MainMenu/ClassButton"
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

@onready var char1 = preload("res://assets/chef.png")
@onready var char2 = preload("res://assets/athlete.png")
@onready var char3 = preload("res://assets/soldier.png")

var selected: int = 0

func _ready() -> void:
	choosebtn.pressed.connect(open_chooseui)
	weapon_btn1.pressed.connect(select_view.bind(1))
	weapon_btn2.pressed.connect(select_view.bind(2))
	weapon_btn3.pressed.connect(select_view.bind(3))
	buy_btn.pressed.connect(buy_rr_equip)
	backbtn.pressed.connect(back)
	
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
		weapon_info.text = "you.
		Ability: none"
		sprite.texture = char1
	elif id == 2:
		weapon_info.text = "you but more athletic.
		Ability: sprint for 10s"
		sprite.texture = char2
	elif id == 3: 
		weapon_info.text = "you but born fearless.
		Ability: charge for 10s"
		sprite.texture = char3
	sync_whole_idk()
		
func sync_whole_idk() -> void:
	if selected == 0: 
		buy_btn.visible = false
	elif selected == 1:
		if Events.normalchar_equipped == true:
			buy_btn.text = "Equipped"
		else:
			buy_btn.text = "Equip"
	elif selected == 2:
		if Events.athletechar_equipped == true:
			buy_btn.text = "Equipped"
		elif Events.athletechar_bought == true:
			buy_btn.text = "Equip"
		else:
			buy_btn.text = "Buy"
	elif selected == 3:
		if Events.bodybuilderchar_equipped == true:
			buy_btn.text = "Equipped"
		elif Events.bodybuilderchar_bought == true:
			buy_btn.text = "Equip"
		else:
			buy_btn.text = "Buy"
	
func buy_rr_equip() -> void:
	if selected == 2 and Events.athletechar_bought == false:
		if Events.money >= Events.athlete_cost:
			Events.money -= Events.athlete_cost
			asp.stream = buy_sfx
			asp.play()
			Events.athletechar_bought = true
			Savemanager.save_g()
		else: 
			asp.stream = fail_sfx
			asp.play()
	elif selected == 3 and Events.bodybuilderchar_bought == false:
		if Events.money >= Events.bodybuilder_cost:
			asp.stream = buy_sfx
			asp.play()
			Events.money -= Events.bodybuilder_cost
			Events.bodybuilderchar_bought = true
			Savemanager.save_g()
		else: 
			asp.stream = fail_sfx
			asp.play()
			
	if selected == 1 and Events.normalchar_bought == true:
		Events.normalchar_equipped = true
		Events.athletechar_equipped = false
		Events.bodybuilderchar_equipped = false
		Savemanager.save_g()
	elif selected == 2 and Events.athletechar_bought == true:
		Events.normalchar_equipped = false
		Events.athletechar_equipped = true
		Events.bodybuilderchar_equipped = false
		Savemanager.save_g()
	elif selected == 3 and Events.bodybuilderchar_bought == true:
		Events.normalchar_equipped = false
		Events.athletechar_equipped = false
		Events.bodybuilderchar_equipped = true
		Savemanager.save_g()
		
	moneylabel.text = str(Events.money)
	sync_whole_idk()
	Events.check_class()
	
func back() -> void:
	chooselayer.visible = false
	mainmenu.visible = true
	weapon_info.visible = false
	buy_btn.visible = false
	Events.check_class()
	Events.play_btn_sfx()
