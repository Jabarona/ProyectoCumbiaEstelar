extends Control

@onready var hover_sound = $select_mouse
@onready var sound_select = $select_player
@onready var timer = $Timer
var naves = ["res://Escene/player1.tscn", "res://Escene/player2.tscn", "res://Escene/player3.tscn", "res://Escene/player4.tscn"]
var nave_seleccionada : int
var stage1_scene_path = "res://Escene/stage_1.tscn"



#Se ejecuta cuando el nodo está listo y el árbol de escenas cargado
func _ready() -> void:
	# Conectar la señal tree_changed al método _on_scene_loaded
	get_tree().connect("tree_changed", Callable(self, "_on_scene_loaded"))


# sonidos cuando el mouse pasa por encima de la nave button
func _on_player_1_mouse_entered() -> void:
	hover_sound.play()

func _on_player_2_mouse_entered() -> void:
	hover_sound.play()

func _on_player_3_mouse_entered() -> void:
	hover_sound.play()

func _on_player_4_mouse_entered() -> void:
	hover_sound.play()



#funciones al presionar el button de cada nave

func _on_player_1_pressed() -> void:
	seleccionar_nave(0)
	

func _on_player_2_pressed() -> void:
	seleccionar_nave(1)
	

func _on_player_3_pressed() -> void:
	seleccionar_nave(2)
	

func _on_player_4_pressed() -> void:
	seleccionar_nave(3)
	



func seleccionar_nave(nave_idx: int) -> void:
	sound_select.play()
	nave_seleccionada = nave_idx
	GameState.nave_seleccionada = naves[nave_seleccionada]  # Guardar la nave seleccionada en el singleton
	timer.start()  # Espera antes de cambiar de escena


# Función que inicia el juego con la nave seleccionada
func _on_timer_timeout() -> void:
	print(naves[nave_seleccionada])
	var nave_escena = load(naves[nave_seleccionada])  # Carga la escena de la nave
	var _nave_instancia = nave_escena.instantiate()  # Instancia la nave seleccionada
	add_child(_nave_instancia)  
	get_tree().change_scene_to_file("res://Escene/stage_1.tscn")  
