extends CanvasLayer

@onready var classbtn: Button = $"../MainMenu/ClassButton"
@onready var classlayer: CanvasLayer = $"."
@onready var mainmenu: CanvasLayer = $"../MainMenu"
@onready var normalbtn: Button = $NormalButton
@onready var athletebtn: Button = $AthleteButton
@onready var bodybtn: Button = $BodybuilderButton
@onready var backbtn: Button = $Back
@onready var moneylabel: Label = $MoneyLabel

func _ready() -> void:
	classbtn.pressed.connect(open_class)
	normalbtn.pressed.connect(equip_normal)
	athletebtn.pressed.connect(buy_athlete)
	athletebtn.pressed.connect(equip_athlete)
	bodybtn.pressed.connect(buy_bodybuilder)
	bodybtn.pressed.connect(equip_bodybuilder)
	backbtn.pressed.connect(back)
	
func open_class() -> void:
	moneylabel.text = "Money: " + str(Events.money)
	classlayer.visible = true
	mainmenu.visible = false
	
func buy_athlete() -> void:
	if Events.money >= Events.athlete_cost and Events.athletechar_bought == false:
		Events.money -= Events.athlete_cost
		moneylabel.text = "Money: " + str(Events.money)
		normalbtn.text = "Equip"
		athletebtn.text = "Equipped"
		Events.athletechar_bought = true
		Events.athletechar_equipped = true
		Events.normalchar_equipped = false
		Events.bodybuilderchar_equipped = false
		Events.check_class()
	else:
		return
	
	if Events.bodybuilderchar_bought == true:
		bodybtn.text = "Equip"
	else:
		return

func buy_bodybuilder() -> void:
	if Events.money >= Events.bodybuilder_cost and Events.bodybuilderchar_bought == false:
		Events.money -= Events.bodybuilder_cost
		moneylabel.text = "Money: " + str(Events.money)
		normalbtn.text = "Equip"
		bodybtn.text = "Equipped"
		Events.bodybuilderchar_bought = true
		Events.athletechar_equipped = false
		Events.normalchar_equipped = false
		Events.bodybuilderchar_equipped = true
		Events.check_class()
	else:
		return
		
	if Events.athletechar_bought == true:
		athletebtn.text = "Equip"
	else:
		return
	
func equip_athlete() -> void:
	normalbtn.text = "Equip"
	athletebtn.text = "Equipped"
	Events.normalchar_equipped = false
	Events.athletechar_equipped = true
	Events.bodybuilderchar_equipped = false
	Events.check_class()
	
	if Events.bodybuilderchar_bought == true:
		bodybtn.text = "Equip"
	else:
		return
	
func equip_bodybuilder() -> void:
	normalbtn.text = "Equip"
	bodybtn.text = "Equipped"
	Events.normalchar_equipped = false
	Events.athletechar_equipped = false
	Events.bodybuilderchar_equipped = true
	Events.check_class()
	
	if Events.athletechar_bought == true:
		athletebtn.text = "Equip"
	else:
		return
	
func equip_normal() -> void:
	normalbtn.text = "Equipped"
	Events.normalchar_equipped = true
	Events.athletechar_equipped = false
	Events.bodybuilderchar_equipped = false
	Events.check_class()
	
	if Events.athletechar_bought == true:
		athletebtn.text = "Equip"
	
	if Events.bodybuilderchar_bought == true:
		bodybtn.text = "Equip"
	
func back() -> void:
	classlayer.visible = false
	mainmenu.visible = true
	
