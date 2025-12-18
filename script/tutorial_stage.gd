extends Node2D

@export var enemy_scenes : Array = [
	"res://Escene/enemy1.tscn", 
	"res://Escene/enemy2.tscn", 
	"res://Escene/enemy3.tscn", 
	"res://Escene/enemy4.tscn"
]

@onready var timer : Timer = $Timer
@onready var salir : Timer = $Salir 
var is_pressing_f = false




func _ready() -> void:
	# Cambia el tamaño de la ventana a 2796x1290
	DisplayServer.window_set_size(Vector2(600, 932))
		# Ajusta la posición de la ventana en la pantalla
	DisplayServer.window_set_position(Vector2(650, 50))
	timer.start()
	
	if not BackgroundAudio.playing:
		BackgroundAudio.play()
	

	
	
	


func _on_timer_timeout() -> void:
	var random_index = randi() % enemy_scenes.size()
	var enemy_scene = load(enemy_scenes[random_index])
	if enemy_scene:
		var enemy_instance = enemy_scene.instantiate()
		self.call_deferred("add_child", enemy_instance)
		var random_x = randf_range(0, 520)
		enemy_instance.position = Vector2(random_x, 0)


func _process(delta: float) -> void:
	if Input.is_action_pressed("f"):
		if not is_pressing_f:
			is_pressing_f = true
			salir.start()  # Inicia el timer cuando `F` es presionado
			if salir.wait_time == 3.0:
				get_tree().change_scene_to_file("res://Escene/Main.tscn")
	elif Input.is_action_just_released("f"):
		is_pressing_f = false
		salir.stop()  # Detiene el timer si se suelta la tecla antes de los 3 segundos

	
