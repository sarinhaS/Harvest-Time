extends Area2D

@export var speed = 500 # Velocidade do projétil
@export var lifetime = 2.0 # Tempo de vida do projétil

var direction = 1 # Direção do projétil (1 = direita, -1 = esquerda)
var damage = 25 # Dano do projétil

func _ready():
	# Conecta sinal de colisão
	body_entered.connect(_on_body_entered)
	
	# Remove o projétil após o tempo de vida
	await get_tree().create_timer(lifetime).timeout
	queue_free()

func set_direction(dir: int):
	direction = dir
	if $AnimatedSprite2D:
		$AnimatedSprite2D.flip_h = (dir < 0)

func set_damage(dmg: int):
	damage = dmg

func _physics_process(delta):
	# Move o projétil
	position += Vector2(direction * speed * delta, 0)
	
	# Remove se sair da tela
	var viewport = get_viewport_rect()
	if position.x < -100 or position.x > viewport.size.x + 100:
		queue_free()

func _on_body_entered(body):
	# Ignora colisão com o player
	if body.name == "Player" or body.name == "CharacterBody2D":
		return
	
	# Se colidir com um mob, causa dano
	if body.has_method("take_damage"):
		body.take_damage(damage)
		queue_free()
	elif body.name.begins_with("Mob"):
		# Tenta encontrar o script do mob
		if body.has_method("take_damage"):
			body.take_damage(damage)
		queue_free()

