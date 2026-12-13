extends Control

@onready var controls_panel: Panel = $ControlsPanel

func _ready() -> void:
	controls_panel.hide()

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scene/room1/room1.tscn")

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_button_pressed() -> void:
	controls_panel.show()

func _on_exit_button_pressed() -> void:
	controls_panel.hide()
