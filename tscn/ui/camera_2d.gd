extends Camera2D

var zoom_step: float = 0.5
var min_zoom: float = 0.5
var max_zoom: float = 2.0

var trauma: float = 0.0
var noise = FastNoiseLite.new()
var noise_y: float = 0.0

func _ready() -> void:
	randomize()
	noise.seed = randi() % 10000
	noise.frequency = 0.5
	Events.shake_cam.connect(add_trauma)

func _process(delta: float) -> void:
	if trauma > 0.0:
		trauma = max(trauma - 0.8 * delta, 0.0)
		shake_cam()
	else:
		trauma = 0.0
		offset = offset.lerp(Vector2.ZERO, 10.5 * delta)
		rotation = lerp(rotation, 0.0, 10.5 * delta)
		
		
func add_trauma(amount: float) -> void:
	if is_nan(amount): 
		return	
	trauma = clamp(trauma + amount, 0.0, 1.0)
	
func shake_cam() -> void:
	var anti_errig = clamp(trauma, 0.0, 1.0)
	var amount = pow(anti_errig, 2.0)
	noise_y += 1.0
	rotation = 0.1 * amount * noise.get_noise_2d(noise.seed, noise_y)
	offset.x = 60.0 * amount * noise.get_noise_2d(noise.seed * 2, noise_y) / max(zoom.x, 0.01)
	offset.y = 60.0 * amount * noise.get_noise_2d(noise.seed * 2, noise_y) / max(zoom.y, 0.01)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			apply_zoom(zoom.x + zoom_step)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			apply_zoom(zoom.x - zoom_step)
			
func apply_zoom(target: float) -> void:
	var c: float = clampf(target, min_zoom, max_zoom)
	var tween = create_tween()
	tween.tween_property(self, "zoom", Vector2(c, c), 0.2)
