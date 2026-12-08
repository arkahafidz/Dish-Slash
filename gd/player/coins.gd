extends Area2D

@onready var coins_label: Label = $"../StatusUI/CoinsLabel"

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		Events.add_coins()
		coins_label.text = "Coins: " + str(Events.money)
		Events.coins_label_triggered.emit()
		queue_free()
