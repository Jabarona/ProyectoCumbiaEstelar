extends CharacterBody2D


@export var duration: float = 100.0  # Duración del power-up en segundos
@export var fall_speed: float = 200.0  # Velocidad a la que el power-up desciende

func _ready() -> void:
	# Detecta colisiones con el jugador
	$Area2D.connect("area_entered", Callable(self, "_on_area_entered"))

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):  # Detecta si el área pertenece al jugador
		# Asegúrate de que `area` tiene el método `activate_triple_shot`
		if area.has_method("activate_triple_shot"):
			area.activate_triple_shot(duration)  # Activa el disparo triple en el jugador
		queue_free()  # Elimina el power-up después de que sea recogido

func _process(delta: float) -> void:
	# Hace que el power-up se mueva hacia abajo constantemente
	position.y += fall_speed * delta
	
	# Si el power-up sale de la pantalla, lo eliminamos
	if position.y > get_viewport_rect().size.y:
		queue_free()
