extends Node2D

func _physics_process(delta: float) -> void:
	global_position.x -= 5; 


func _on_dano_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		var alvo = body; 
		alvo.speed_x += 25
