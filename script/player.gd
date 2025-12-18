extends Node2D  

var velocidad: float = 500  # La velocidad de la nave
@export var pre_bullet = preload("res://Escene/bullet.tscn")
@onready var impact_player = $AudioStreamPlayer2D
@onready var laser = $laser
@onready var sound_powerup = $powerup
var is_triple_shot_active: bool = false  # Cambiado a is_triple_shot_active
var triple_shot_timer: Timer
var readyToShoot = true  # Controla el tiempo entre disparos




func _ready() -> void:
	# Crea y configura el temporizador para el disparo triple si no existe
	triple_shot_timer = Timer.new()
	add_child(triple_shot_timer)
	triple_shot_timer.connect("timeout", Callable(self, "_deactivate_triple_shot"))

func _process(delta: float) -> void:
	var input_vector = Vector2.ZERO
	if Input.is_action_pressed("ui_right"):
		position.x += velocidad * delta
	if Input.is_action_pressed("ui_left"):
		position.x -= velocidad * delta
	if Input.is_action_pressed("ui_up"):
		position.y -= velocidad * delta
	if Input.is_action_pressed("ui_down"):
		position.y += velocidad * delta
	if Input.is_action_pressed("ui_select"):
		shoot()
	
	input_vector = input_vector.normalized() * velocidad * delta
	position += input_vector

	# Limita la posición dentro de los márgenes de la ventana
	position.x = clamp(position.x, 0, 520)
	position.y = clamp(position.y, 60, 860)

func activate_triple_shot(duration: float) -> void:
	is_triple_shot_active = true  # Cambiado a is_triple_shot_active
	# Inicia el temporizador con la duración especificada
	triple_shot_timer.start(duration)

func _deactivate_triple_shot() -> void:
	is_triple_shot_active = false  # Cambiado a is_triple_shot_active

func shoot():
	if readyToShoot:
		laser.play()
		# Disparo triple si el power-up está activo
		if is_triple_shot_active:  # Cambiado a is_triple_shot_active
			var bullet_instance_main = pre_bullet.instantiate()
			bullet_instance_main.position = position + Vector2(40, -20)
			get_tree().current_scene.add_child(bullet_instance_main)
			
			var bullet_instance_left = pre_bullet.instantiate()
			bullet_instance_left.position = position + Vector2(30, -20)
			bullet_instance_left.rotation_degrees = -10  # Inclina hacia la izquierda
			get_tree().current_scene.add_child(bullet_instance_left)
			
			var bullet_instance_right = pre_bullet.instantiate()
			bullet_instance_right.position = position + Vector2(50, -20)
			bullet_instance_right.rotation_degrees = 10  # Inclina hacia la derecha
			get_tree().current_scene.add_child(bullet_instance_right)
		else:
			# Disparo normal
			var bullet_instance = pre_bullet.instantiate()
			bullet_instance.position = position + Vector2(40, -20)
			get_tree().current_scene.add_child(bullet_instance)
		
		readyToShoot = false
		await get_tree().create_timer(0.3).timeout
		readyToShoot = true

func game_over() -> void:
	if get_tree():
		visible = false
		impact_player.stop()
		GameState.energia = 0
		#await get_tree().create_timer(5.0).timeout		
		get_tree().change_scene_to_file("res://Escene/game_over.tscn")
	else:
		print("Error: get_tree() returned null")

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		GameState.energia -= 20
		impact_player.play()
		
		if GameState.energia <= 0:			
			call_deferred("game_over")  # Llamar game_over de forma diferida
		area.queue_free()  # Elimina el enemigo al colisionar
	
	if area.is_in_group("tutorial"):
		area.queue_free()
	
	if area.is_in_group("PowerUpBullet"):
		activate_triple_shot(10.0)  # Activa el disparo triple por 10 segundos
		area.queue_free()  # Elimina el power-up después de la colisión
		sound_powerup.play()
		
