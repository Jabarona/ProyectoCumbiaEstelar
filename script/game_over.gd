extends Control

@onready var reclamar = $VBoxContainer/reclamar
@onready var hover_sound = $AudioStreamPlayer2D
@onready var home = $home
@onready var puntaje = $highscore

var CUPO = ["PORUSB5","PORUSB10", "PORUSB15"]

func _ready() -> void:
	# Ajusta el tamaño de la ventana
	DisplayServer.window_set_size(Vector2(1152, 642))
	DisplayServer.window_set_position(Vector2(450, 50))
	if not BackgroundAudio.playing:
		BackgroundAudio.play()
	print(GameState.puntos)	
	# Get points from GameState (assuming it's accessible)
	var puntos = GameState.puntos
	print("Current points:", puntos)

	
	var descuento = 0
	if puntos >= 1000:
		descuento = CUPO[2]  # 15% discount for 100+ points
		reclamar.disabled = false
	elif puntos >= 2000:
		descuento = CUPO[1]  # 10% discount for 50-99 points
		reclamar.disabled = false
	elif puntos >=500:
		descuento = CUPO[0]  # 5% discount for < 50 points
		reclamar.disabled = false		
	else:
		reclamar.disabled = true
	GameState.descuento = descuento
	print(GameState.descuento)
	

	# Store descuento for later use (assuming a global variable or scene switching)
	var global_descuento = descuento


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(_delta):
	$highscore.text = str("Highscore: " ,GameState.puntos)
	

func _on_reintentar_pressed() -> void:
	get_tree().change_scene_to_file("res://Escene/stage_1.tscn")
	GameState.reset_game()

func _on_home_pressed() -> void:
	get_tree().change_scene_to_file("res://Escene/Main.tscn")


func _on_reclamar_pressed() -> void:
	# Access and use the stored descuento variable (replace with actual logic)
	print("Claiming reward with discount:", GameState.descuento)

	# Navigate to form scene (replace with actual scene switching)
	get_tree().change_scene_to_file("res://Escene/formulario.tscn")

   

func _on_reintentar_mouse_entered() -> void:
	hover_sound.play()


func _on_reclamar_mouse_entered() -> void:
	hover_sound.play()


func _on_home_mouse_entered() -> void:
	hover_sound.play()
