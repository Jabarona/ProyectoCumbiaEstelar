extends CharacterBody2D


@export var velocidad : float = 300.0  # Velocidad del enemigo


func _process(delta: float) -> void:
	position += Vector2(0, 1) * velocidad * delta  # Se mueve hacia la izquierda


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("bullet"):
		GameState.puntos +=10
		queue_free()
		

	if area.is_in_group("player"):
		queue_free()
