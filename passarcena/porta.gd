extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		# pega o nó transition na cena atual
		var transition = get_tree().current_scene.get_node("transition")
		var animator = transition.get_node("fill/animation")

		# toca a animação de transição
		animator.play("transition in")

		# espera a animação terminar
		await animator.animation_finished

		# troca de cena
		get_tree().change_scene_to_file("res://cenas/fora_da_escola.tscn")
