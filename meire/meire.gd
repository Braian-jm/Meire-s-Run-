extends CharacterBody2D
# -----------------------
# VARIÁVEIS
# -----------------------
var speed_x: float = -65 # Velocidade inicial para esquerda
var normal_speed: float = -60  # Guarda a velocidade original
var morto = false;
@onready var player: CharacterBody2D = $"../player"
@onready var idle: AnimatedSprite2D = $idle
@onready var timer: Timer = $end_timer
const LIVRO = preload("res://meire/livro.tscn")


# -----------------------
# FÍSICA
# -----------------------
func _physics_process(delta: float) -> void:
	# Movimento automático para esquerda
	velocity.x = speed_x

	# Movimento do jogador: apenas cima/baixo com clique único
	
	
	if Input.is_action_just_pressed("ui_up") && morto == false:
		velocity.y = -2000
	elif Input.is_action_just_pressed("ui_down") && morto == false:
		velocity.y = 2000
	else:
		velocity.y = 0

	move_and_slide()




func _on_morte_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		end_game();

func end_game(): 
	morto = true;
	player.morto = true; 
	idle.animation = "idle"
	speed_x = 0; 
	normal_speed = 0; 
	player.speed_x = 0; 
	player.normal_speed = 0;
	timer.start(2)
	


func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()


func _on_attack_colldown_timeout() -> void:
	var livro_inst = LIVRO.instantiate(); 
	livro_inst.global_position = self.global_position; 
	get_parent().add_child(livro_inst); 
	print("oloko")
