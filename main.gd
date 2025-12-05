extends Node

# Configurações exportáveis (podem ser ajustadas no Inspector)
@export var ground_y: float = 700
@export var ground_width: float = 2000
@export var ground_height: float = 50
@export var player_start_x: float = 400
@export var player_start_y: float = 500

func _ready():
	# Cria todos os elementos da cena
	create_ground()
	# Player e Mob já são instanciados pela cena, mas você pode criar programaticamente também
	# create_player()
	# create_enemies()

func create_ground():
	"""Cria o chão com colisão programaticamente"""
	# Verifica se o chão já existe (para não duplicar)
	if has_node("Fase 1/Ground"):
		return
	
	# Cria o StaticBody2D
	var ground = StaticBody2D.new()
	ground.name = "Ground"
	ground.position = Vector2(0, ground_y)
	
	# Cria o CollisionShape2D
	var collision = CollisionShape2D.new()
	
	# Cria a forma retangular
	var shape = RectangleShape2D.new()
	shape.size = Vector2(ground_width, ground_height)
	
	# Atribui a forma ao CollisionShape2D
	collision.shape = shape
	
	# Adiciona o CollisionShape2D ao Ground
	ground.add_child(collision)
	
	# Adiciona o Ground à cena
	$Fase 1.add_child(ground)
	
	print("Chão criado programaticamente!")

func create_player():
	"""Cria o player programaticamente (se não estiver na cena)"""
	if has_node("Fase 1/Player"):
		return
	
	var player_scene = load("res://player.tscn")
	var player = player_scene.instantiate()
	player.position = Vector2(player_start_x, player_start_y)
	player.name = "Player"
	$Fase 1.add_child(player)
	
	print("Player criado programaticamente!")

func create_enemies():
	"""Cria inimigos programaticamente"""
	var mob_scene = load("res://mob.tscn")
	var enemy_positions = [
		Vector2(200, 600),
		Vector2(500, 600),
		Vector2(800, 600)
	]
	
	for i in range(enemy_positions.size()):
		var mob = mob_scene.instantiate()
		mob.position = enemy_positions[i]
		mob.name = "Mob" + str(i)
		$Fase 1.add_child(mob)
	
	print("Inimigos criados programaticamente!")

func create_platform(pos: Vector2, size: Vector2, name: String = "Platform"):
	"""Função auxiliar para criar plataformas"""
	var platform = StaticBody2D.new()
	platform.name = name
	platform.position = pos
	
	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	shape.size = size
	collision.shape = shape
	
	platform.add_child(collision)
	$Fase 1.add_child(platform)
	
	return platform

