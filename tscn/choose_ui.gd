extends CanvasLayer

@onready var choosebtn: Button = $"../MainMenu/ChooseButton"
@onready var chooselayer: CanvasLayer = $"."
@onready var mainmenu: CanvasLayer = $"../MainMenu"
@onready var knifebtn: Button = $KnifeButton
@onready var hammerbtn: Button = $HammerButton
@onready var chainsawbtn: Button = $ChainsawButton
@onready var backbtn: Button = $Back
@onready var moneylabel: Label = $MoneyLabel

func _ready() -> void:
	choosebtn.pressed.connect(open_chooseui)
	knifebtn.pressed.connect(equip_knife)
	hammerbtn.pressed.connect(buy_hammer)
	hammerbtn.pressed.connect(equip_hammer)
	chainsawbtn.pressed.connect(buy_chainsaw)
	chainsawbtn.pressed.connect(equip_chainsaw)
	backbtn.pressed.connect(back)
	
func open_chooseui() -> void:
	moneylabel.text = "Money: " + str(Events.money)
	chooselayer.visible = true
	mainmenu.visible = false
	
func buy_hammer() -> void:
	if Events.money >= Events.hammer_cost and Events.hammer_bought == false:
		Events.money -= Events.hammer_cost
		moneylabel.text = "Money: " + str(Events.money)
		knifebtn.text = "Equip"
		hammerbtn.text = "Equipped"
		Events.hammer_bought = true
		Events.hammer_equipped = true
		Events.knife_equipped = false
		Events.chainsaw_equipped = false
		Events.check_weapon()
	else:
		return
	
	if Events.chainsaw_bought == true:
		chainsawbtn.text = "Equip"
	else:
		return

func buy_chainsaw() -> void:
	if Events.money >= Events.chainsaw_cost and Events.chainsaw_bought == false:
		Events.money -= Events.chainsaw_cost
		moneylabel.text = "Money: " + str(Events.money)
		knifebtn.text = "Equip"
		chainsawbtn.text = "Equipped"
		Events.chainsaw_bought = true
		Events.hammer_equipped = false
		Events.knife_equipped = false
		Events.chainsaw_equipped = true
		Events.check_weapon()
	else:
		return
		
	if Events.hammer_bought == true:
		hammerbtn.text = "Equip"
	else:
		return
	
func equip_hammer() -> void:
	knifebtn.text = "Equip"
	hammerbtn.text = "Equipped"
	Events.knife_equipped = false
	Events.hammer_equipped = true
	Events.chainsaw_equipped = false
	Events.check_weapon()
	
	if Events.chainsaw_bought == true:
		chainsawbtn.text = "Equip"
	else:
		return
	
func equip_chainsaw() -> void:
	knifebtn.text = "Equip"
	chainsawbtn.text = "Equipped"
	Events.knife_equipped = false
	Events.hammer_equipped = false
	Events.chainsaw_equipped = true
	Events.check_weapon()
	
	if Events.hammer_bought == true:
		hammerbtn.text = "Equip"
	else:
		return
	
func equip_knife() -> void:
	knifebtn.text = "Equipped"
	Events.knife_equipped = true
	Events.hammer_equipped = false
	Events.chainsaw_equipped = false
	Events.check_weapon()
	
	if Events.hammer_bought == true:
		hammerbtn.text = "Equip"
	else:
		return
	
	if Events.chainsaw_bought == true:
		chainsawbtn.text = "Equip"
	else:
		return
	
func back() -> void:
	chooselayer.visible = false
	mainmenu.visible = true
	
