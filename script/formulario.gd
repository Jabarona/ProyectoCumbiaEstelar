extends Control
@onready var hover_sound = $AudioStreamPlayer2D
@onready var name_input = $VBoxContainer/name  # Nodo del campo de nombre
@onready var email_input = $VBoxContainer/email  # Nodo del campo de email
@onready var http_request = $HTTPRequest

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
		# Ajusta el tamaño de la ventana
	DisplayServer.window_set_size(Vector2(1152, 642))
	DisplayServer.window_set_position(Vector2(450, 50))
	if not BackgroundAudio.playing:
		BackgroundAudio.play()
	GameState.puntos
	print(GameState.puntos)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(_delta):
	$descuento.text = str(GameState.descuento)

func _on_home_pressed() -> void:
	get_tree().change_scene_to_file("res://Escene/Main.tscn")

func _on_button_pressed() -> void:
	var player_name = name_input.text
	var player_email = email_input.text
	var player_puntaje = int(GameState.puntos)
	var player_descuento = $descuento.text
	
	# Asegurarse de que los campos no estén vacíos
	if player_name == "" or player_email == "":
		print("Por favor completa todos los campos.")
		return

	# Configurar la solicitud HTTP para enviar los datos al servidor
	var url = "http://127.0.0.1:8000/jugadores/save_user_data/" # Reemplaza con tu URL real
	var body = {
		"name": player_name,
		"email": player_email,
		"puntos": player_puntaje,
		"cupon": player_descuento,
	}
	var json_body = JSON.stringify(body)

	# Enviar la solicitud HTTP
	var headers = ["Content-Type: application/json"]
	var error = http_request.request(url, headers, HTTPClient.METHOD_POST, json_body)
	
	
	
	if error != OK:
		print("Error al enviar la solicitud HTTP: ", error)
		return

	print("Solicitud enviada al servidor")


# Esta función se llama cuando la solicitud HTTP se completa
func _on_http_request_request_completed(result: int, response_code: int, headers: PackedStringArray, body: PackedByteArray) -> void:
	if response_code == 200:
		print("Datos guardados exitosamente.")
	else:
		print("Error al guardar los datos. Código de respuesta: ", response_code)
	
	# Resetear el juego y cambiar de escena
	GameState.reset_game()
	get_tree().change_scene_to_file("res://Escene/Main.tscn")








func _on_button_mouse_entered() -> void:
	hover_sound.play()

func _on_home_mouse_entered() -> void:
	hover_sound.play()

func _on_name_mouse_entered() -> void:
	hover_sound.play()

func _on_email_mouse_entered() -> void:
	hover_sound.play()
