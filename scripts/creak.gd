extends Area2D

@onready var creak_sound: AudioStreamPlayer2D = $CreakZone/CreakSound

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		creak_sound.play()
	if body.is_in_group("player"):
		if has_node("CreakSound"):
			$CreakSound.play()
		get_tree().call_group("sound_monsters", "hear_noise", global_position)
		
