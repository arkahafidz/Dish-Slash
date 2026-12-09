extends CanvasLayer

@onready var classbtn: Button = $"../MainMenu/ClassButton"
@onready var classlayer: CanvasLayer = $"."
@onready var mainmenu: CanvasLayer = $"../MainMenu"
@onready var class_btn1: Button = $ClassScroll/Class/ClassButton
@onready var class_btn2: Button = $ClassScroll/Class2/ClassButton
@onready var class_btn3: Button = $ClassScroll/Class3/ClassButton
@onready var backbtn: Button = $Back
@onready var moneylabel: Label = $MoneyLabel

func _ready() -> void:
	classbtn.pressed.connect(open_class)
	class_btn1.pressed.connect(equip_normal)
	class_btn2.pressed.connect(buy_athlete)
	class_btn2.pressed.connect(equip_athlete)
	class_btn3.pressed.connect(buy_bodybuilder)
	class_btn3.pressed.connect(equip_bodybuilder)
	backbtn.pressed.connect(back)
	
func open_class() -> void:
	moneylabel.text = "Coins: " + str(Events.money)
	classlayer.visible = true
	mainmenu.visible = false
	
func buy_athlete() -> void:
	if Events.money >= Events.athlete_cost and Events.athletechar_bought == false:
		Events.money -= Events.athlete_cost
		moneylabel.text = "Coins: " + str(Events.money)
		class_btn1.text = "Equip"
		class_btn2.text = "Equipped"
		Events.athletechar_bought = true
		Events.athletechar_equipped = true
		Events.normalchar_equipped = false
		Events.bodybuilderchar_equipped = false
		Events.check_class()
	
	if Events.bodybuilderchar_bought == true:
		class_btn3.text = "Equip"

func buy_bodybuilder() -> void:
	if Events.money >= Events.bodybuilder_cost and Events.bodybuilderchar_bought == false:
		Events.money -= Events.bodybuilder_cost
		moneylabel.text = "Coins: " + str(Events.money)
		class_btn1.text = "Equip"
		class_btn3.text = "Equipped"
		Events.bodybuilderchar_bought = true
		Events.athletechar_equipped = false
		Events.normalchar_equipped = false
		Events.bodybuilderchar_equipped = true
		Events.check_class()
		
	if Events.athletechar_bought == true:
		class_btn2.text = "Equip"
	
func equip_athlete() -> void:
	if Events.athletechar_bought == true:
		class_btn1.text = "Equip"
		class_btn2.text = "Equipped"
		Events.normalchar_equipped = false
		Events.athletechar_equipped = true
		Events.bodybuilderchar_equipped = false
		Events.check_class()
	
	if Events.bodybuilderchar_bought == true:
		class_btn3.text = "Equip"
	
func equip_bodybuilder() -> void:
	if Events.bodybuilderchar_bought == true:
		class_btn1.text = "Equip"
		class_btn3.text = "Equipped"
		Events.normalchar_equipped = false
		Events.athletechar_equipped = false
		Events.bodybuilderchar_equipped = true
		Events.check_class()
	
	if Events.athletechar_bought == true:
		class_btn2.text = "Equip"

func equip_normal() -> void:
	class_btn1.text = "Equipped"
	Events.normalchar_equipped = true
	Events.athletechar_equipped = false
	Events.bodybuilderchar_equipped = false
	Events.check_class()
	
	if Events.athletechar_bought == true:
		class_btn2.text = "Equip"
	
	if Events.bodybuilderchar_bought == true:
		class_btn3.text = "Equip"
	
func back() -> void:
	classlayer.visible = false
	mainmenu.visible = true
	
func recheck_value() -> void:
	if Events.normalchar_equipped == true:
		class_btn1.text = "Equipped"
	if Events.athletechar_bought == true:
		class_btn2.text = "Equip"
		if Events.athletechar_equipped == true:
			class_btn2.text = "Equipped"
	if Events.bodybuilderchar_bought == true:
		class_btn3.text = "Equip"
		if Events.bodybuilderchar_equipped == true:
			class_btn3.text = "Equipped"
	
