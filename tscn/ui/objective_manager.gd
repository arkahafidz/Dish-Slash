extends CanvasLayer

@onready var obj_map1 = $"../ObjectiveMap1"
@onready var obj_label: Label = $"../StatusUI/ObjectiveTarget"
@onready var spawn_point: Node2D = $"../ObjectiveMap1/SpawnPoint_C"
@onready var game_over: CanvasLayer = $"../Gameover"
@onready var game_over_label: Label = $"../Gameover/Label"
@onready var dialogue_label: Label = $"../StatusUI/DialogueLabel"

var started = false

func _ready() -> void:
	Events.start_obj1.connect(start_obj1)
	
func _process(delta: float) -> void:
	if started == true:
		obj_label.text = "Eliminate 30 Cheeses (" + str(Events.cheese_eliminated) + "/30)"
		if Events.cheese_eliminated >= 30:
			obj1_finished()
			Events.cheese_eliminated = 0
	
func start_obj1() -> void:
	dialogue_label.text = "You: ouchh thats hurts"
	await get_tree().create_timer(2.0).timeout
	dialogue_label.text = "You: what is this place..?"
	await get_tree().create_timer(2.0).timeout
	dialogue_label.text = "You: did i smell cheesy things? weird"
	await get_tree().create_timer(2.0).timeout
	dialogue_label.text = "CHEESE: WHAT DID U SAY???!!!"
	await get_tree().create_timer(2.0).timeout
	dialogue_label.text = "You: oh damn."
	await get_tree().create_timer(2.0).timeout
	dialogue_label.visible = false
	started = true
	Events.obj1_running = true
	Events.game_running = true
	obj_label.text = "Eliminate 30 Cheeses (" + str(Events.cheese_eliminated) + "/30)"
	
func obj1_finished() -> void:
	Events.clear_map.emit()
	game_over.visible = true
	game_over_label.text = "You won (+50 Coins)"
	Events.game_running = false
	Events.obj1_running = false
	started = false
	Events.money += 50
	
