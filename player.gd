extends Area2D

@export var speed = 300 # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.

func _ready():  # quando chama a cena
	screen_size = get_viewport_rect().size

func _process(delta):# coordenadas
	var velocity = Vector2.ZERO # vetor de movimento de um player (padrão 0,0)
	if Input.is_action_pressed("mover_direita"): # verifica se o botão está pressionado (returns true)
		velocity.x += 1
	if Input.is_action_pressed("mover_esquerda"):
		velocity.x -= 1
	if Input.is_action_pressed("mover_baixo"):
		velocity.y += 1
	if Input.is_action_pressed("mover_cima"):
		velocity.y -= 1

	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
		
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)
