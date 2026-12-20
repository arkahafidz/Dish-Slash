extends CanvasLayer

@onready var obj_map1 = $"../ObjectiveMap1"
@onready var obj_label: Label = $"../StatusUI/ObjectiveTarget"
@onready var spawn_point: Node2D = $"../ObjectiveMap1/SpawnPoint_C"
@onready var game_over: CanvasLayer = $"../Gameover"	
@onready var game_over_label: Label = $"../Gameover/Label"
@onready var dialogue_label: Label = $"../StatusUI/DialogueLabel"
@onready var pause_button: Button = $"../PauseMenu/MenuButton"

var started = false

func _ready() -> void:
	Events.start_obj1.connect(start_obj1)
	Events.player_died_obj1.connect(player_died)
	
func _process(delta: float) -> void:
	if started == true:
		obj_label.text = "Eliminate 30 Cheese (" + str(Events.cheese_eliminated) + "/30)"
		if Events.cheese_eliminated >= 30:
			obj1_finished()
			
func start_obj1() -> void:
	Events.can_spawn_obj1 = true
	pause_button.visible = false
	dialogue_label.text = "You: Aww, it hurts.."
	await get_tree().create_timer(2.0).timeout
	dialogue_label.text = "You: What kind of strange place is this..?"
	await get_tree().create_timer(2.0).timeout
	dialogue_label.text = "You: AND WHAT IS THAT SMELL? IT'S SO STRANGE"
	await get_tree().create_timer(2.0).timeout
	dialogue_label.text = "CHEESE: WHAT ARE YOU SAYING????!!!"
	await get_tree().create_timer(2.0).timeout
	dialogue_label.text = "You: Damn, it looks like I'm going to die.."
	await get_tree().create_timer(2.0).timeout
	pause_button.visible = true
	dialogue_label.visible = false
	started = true
	Events.obj1_running = true
	Events.game_running = true
	obj_label.text = "Eliminate 30 Cheese (" + str(Events.cheese_eliminated) + "/30)"
	
func obj1_finished() -> void:
	Events.clear_map.emit()
	Events.cheese_eliminated = 0
	game_over.visible = true
	game_over_label.text = "You won :) (+50 Coins)"
	Events.game_running = false
	Events.obj1_running = false
	started = false
	Events.money += 50
	
func player_died() -> void:
	Events.clear_map.emit()
	Events.cheese_eliminated = 0
	Events.can_spawn_obj1 = false
	game_over.visible = true
	game_over_label.text = "You lose :("
	Events.game_running = false
	Events.obj1_running = false
	started = false
	
