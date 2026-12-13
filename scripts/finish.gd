extends Area2D

var is_won := false

func _on_body_entered(body: Node2D) -> void:
	if is_won:
		return
		
	if body.is_in_group("player") or body.name == "Player":
		is_won = true
		show_win_screen()

func show_win_screen() -> void:
	# Создаём слой поверх всей игры
	var canvas = CanvasLayer.new()
	get_tree().current_scene.add_child(canvas)
	
	# Создаём чёрный фон на весь экран
	var bg = ColorRect.new()
	bg.color = Color.BLACK
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	canvas.add_child(bg)
	
	# Создаём надпись по центру
	var label = Label.new()
	label.text = "You managed to escape the monsters, but for how long?"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.set_anchors_preset(Control.PRESET_FULL_RECT)
	label.add_theme_font_size_override("font_size", 32)
	bg.add_child(label)
