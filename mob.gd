extends RigidBody2D

@export var speed = 200
var player : Node2D

func _ready():
	player = get_parent().get_node("player") # caminho relativo ao Main
	position = get_viewport_rect().size / 2

func _physics_process(delta):
	if player:
		var direcao = (player.position - position).normalized()
		linear_velocity = direcao * speed
