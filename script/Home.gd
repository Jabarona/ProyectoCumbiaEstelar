extends Control


@onready var hover_sound = $AudioStreamPlayer2D
@onready var portada_sound = $AudioStreamPlayer2D2



func _ready() -> void:
	# Ajusta el tamaño de la ventana
	DisplayServer.window_set_size(Vector2(1152, 642))
	DisplayServer.window_set_position(Vector2(450, 50))
	if not BackgroundAudio.playing:
		BackgroundAudio.play()
	

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Escene/select_player.tscn")


func _on_tutorial_pressed() -> void:
	get_tree().change_scene_to_file("res://Escene/tutorial_stage.tscn")


func _on_play_mouse_entered() -> void:
	hover_sound.play()

func _on_tutorial_mouse_entered() -> void:
	hover_sound.play()
