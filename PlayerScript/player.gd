extends CharacterBody2D

# -----------------------
# VARIÁVEIS
# -----------------------
var speed_x: float = -100   # Velocidade inicial para esquerda
var normal_speed: float = -100  # Guarda a velocidade original

# -----------------------
# FÍSICA
# -----------------------
func _physics_process(delta: float) -> void:
	# Movimento automático para esquerda
	velocity.x = speed_x

	# Movimento do jogador: apenas cima/baixo com clique único
	if Input.is_action_just_pressed("ui_up"):
		velocity.y = -2000
	elif Input.is_action_just_pressed("ui_down"):
		velocity.y = 2000
	else:
		velocity.y = 0

	move_and_slide()

# -----------------------
# SENSOR - COLISÃO
# -----------------------
# Chamado quando o player entra na área de colisão
func _on_sensor_body_entered(body: Node) -> void:
	if body == self:  # garante que é o player
		speed_x += 25  # diminui (fica mais lento)
		print("Velocidade atual:", speed_x)


func _on_seta_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
