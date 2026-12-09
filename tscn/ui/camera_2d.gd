extends Camera2D

var zoom_step: float = 0.5
var min_zoom: float = 0.5
var max_zoom: float = 2.0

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
