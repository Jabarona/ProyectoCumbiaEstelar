extends CharacterBody2D

@export var speed : float = 400.0



func _physics_process(delta: float) -> void:
	position.y -= 20


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		GameState.puntos += 10  # Agrega puntaje al colisionar		
		queue_free()
