extends Node2D

@export var enemy_scenes : Array = [
	"res://Escene/enemy1.tscn", 
	"res://Escene/enemy2.tscn", 
	"res://Escene/enemy3.tscn", 
	"res://Escene/enemy4.tscn"
]

@export var power_up_scene = preload("res://Escene/power_up_bullet.tscn")  # Carga el recurso del power-up
@export var power_up_interval: float = 30.0  # Intervalo de aparición del power-up en segundos

@onready var timer : Timer = $Timer
@onready var difficulty_timer : Timer = $DifficultyTimer
@onready var timerPowerUp : Timer = $powerUpBullet




var initial_wait_time: float = 1.0  # Tiempo de espera inicial del timer en segundos
var difficulty_increase_interval: float = 30.0  # Cada 30 segundos se aumentará la intensidad
var wait_time_decrease: float = 0.2  # Disminución del tiempo de espera para cada incremento de dificultad

@onready var image_node : TextureRect = $TextureRect 
@export var speed : float = 50.0  # Velocidad de movimiento hacia abajo
var start_position : Vector2  # La posición inicial de la imagen


func _ready() -> void:
	start_position = image_node.position
	timer.wait_time = initial_wait_time
	timer.start()
	
	# Configura el temporizador del power-up
	timerPowerUp.wait_time = power_up_interval
	timerPowerUp.start()
	
	# Configura el temporizador de dificultad para que aumente la intensidad cada 30 segundos
	difficulty_timer.wait_time = difficulty_increase_interval
	difficulty_timer.start()
	
	# Resetea el puntaje y la vida
	GameState.reset_game()
	
	# Cambia el tamaño de la ventana y ajusta su posición
	DisplayServer.window_set_size(Vector2(600, 932))
	DisplayServer.window_set_position(Vector2(650, 50))
	
	if not BackgroundAudio.playing:
		BackgroundAudio.play()
	
	if GameState.nave_seleccionada:
		var nave_escena = load(GameState.nave_seleccionada)
		var nave_instancia = nave_escena.instantiate()
		add_child(nave_instancia)  # Añadir la nave a `stage_1`
		nave_instancia.position = Vector2(250, 800)  # Posición inicial de la nave, ajusta según necesites





func _on_timer_timeout() -> void:
# Este método se ejecuta cuando el Timer principal se agota
	var random_index = randi() % enemy_scenes.size()
	var enemy_scene = load(enemy_scenes[random_index])
	if enemy_scene:
		var enemy_instance = enemy_scene.instantiate()
		self.call_deferred("add_child", enemy_instance)
		var random_x = randf_range(0, 520)
		enemy_instance.position = Vector2(random_x, 0)
		enemy_instance.add_to_group("enemyShip")
	

# Este método se ejecuta cada 30 segundos para aumentar la dificultad
func _on_difficulty_timer_timeout() -> void:
	# Aumenta la intensidad reduciendo el tiempo de espera del timer principal
	timer.wait_time = max(0.2, timer.wait_time - wait_time_decrease)  # Evita que el tiempo sea menor a 0.2 segundos

func _physics_process(_delta):
	$hud/Dpoints.text = str(GameState.energia)
	$hud/points.text = str(GameState.puntos)

func _process(delta: float) -> void:
	# Calcula la altura de la pantalla y de la imagen
	var screen_height = get_viewport_rect().size.y
	var image_height = image_node.texture.get_height()
	
	# Mueve la imagen hacia abajo
	image_node.position.y += speed * delta
	
	# Reinicia la posición de la imagen si ha salido completamente de la pantalla
	if image_node.position.y >= screen_height:
		image_node.position.y = -image_height  # Coloca la imagen justo fuera de la pantalla en la parte superior


func _on_power_up_bullet_timeout() -> void:
	# Genera el power-up en una posición aleatoria en la parte superior de la pantalla
	if power_up_scene:
		var power_up_instance = power_up_scene.instantiate()
		var random_x = randf_range(0, 520)  # Genera una posición X aleatoria dentro del rango de la pantalla
		power_up_instance.position = Vector2(random_x, 0)  # Coloca el power-up en la parte superior de la pantalla
		add_child(power_up_instance)		
		power_up_instance.add_to_group("PowerUp")  # Añade el power-up al grupo correspondiente, si es necesario.
		if not BackgroundAudio.playing:
			BackgroundAudio.play()
