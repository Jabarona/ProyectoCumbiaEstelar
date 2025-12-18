extends Node2D  

var velocidad: float = 500  # La velocidad de la nave
@export var pre_bullet = preload("res://Escene/bullet.tscn")
@onready var impact_player = $AudioStreamPlayer2D
@onready var laser = $laser

var readyToShoot = true





func _ready() -> void:
	pass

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

func shoot():
	if readyToShoot:
		laser.play()
		# Disparo normal
		var bullet_instance = pre_bullet.instantiate()
		bullet_instance.position = position + Vector2(40, -20)
		get_tree().current_scene.add_child(bullet_instance)
		readyToShoot = false
		await get_tree().create_timer(0.3).timeout
		readyToShoot = true



func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		GameState.energia -= 20
		impact_player.play()
		

	
	
