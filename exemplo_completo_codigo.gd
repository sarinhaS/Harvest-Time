# Exemplo completo: Criar toda a cena apenas com código
# Este script pode ser usado para criar uma cena completamente nova

extends Node2D

# ============================================
# CONFIGURAÇÕES (ajuste conforme necessário)
# ============================================
@export var ground_y: float = 700
@export var ground_width: float = 2000
@export var ground_height: float = 50

@export var player_start_pos: Vector2 = Vector2(400, 500)

@export var enemy_count: int = 3
@export var enemy_spacing: float = 300

# ============================================
# FUNÇÃO PRINCIPAL
# ============================================
func _ready():
	print("=== Criando cena completamente com código ===")
	create_world()
	print("=== Cena criada com sucesso! ===")

# ============================================
# CRIAÇÃO DO MUNDO
# ============================================
func create_world():
	create_ground()
	create_player()
	create_enemies()
	create_platforms()
	create_background()

# ============================================
# CRIAÇÃO DO CHÃO
# ============================================
func create_ground():
	"""Cria o chão principal com colisão"""
	var ground = StaticBody2D.new()
	ground.name = "Ground"
	ground.position = Vector2(0, ground_y)
	
	# Adiciona colisão
	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	shape.size = Vector2(ground_width, ground_height)
	collision.shape = shape
	ground.add_child(collision)
	
	# Adiciona à cena
	add_child(ground)
	print("✓ Chão criado")

# ============================================
# CRIAÇÃO DO PLAYER
# ============================================
func create_player():
	"""Cria o player carregando a cena"""
	var player_scene = load("res://player.tscn")
	if player_scene:
		var player = player_scene.instantiate()
		player.position = player_start_pos
		player.name = "Player"
		add_child(player)
		print("✓ Player criado")
	else:
		print("✗ Erro: Não foi possível carregar player.tscn")

# ============================================
# CRIAÇÃO DE INIMIGOS
# ============================================
func create_enemies():
	"""Cria múltiplos inimigos"""
	var mob_scene = load("res://mob.tscn")
	if not mob_scene:
		print("✗ Erro: Não foi possível carregar mob.tscn")
		return
	
	for i in range(enemy_count):
		var mob = mob_scene.instantiate()
		mob.position = Vector2(200 + i * enemy_spacing, ground_y - 50)
		mob.name = "Mob" + str(i)
		add_child(mob)
	
	print("✓ ", enemy_count, " inimigos criados")

# ============================================
# CRIAÇÃO DE PLATAFORMAS
# ============================================
func create_platforms():
	"""Cria plataformas flutuantes"""
	var platforms_data = [
		{"pos": Vector2(300, 500), "size": Vector2(200, 30)},
		{"pos": Vector2(600, 400), "size": Vector2(200, 30)},
		{"pos": Vector2(900, 550), "size": Vector2(150, 30)}
	]
	
	for i in range(platforms_data.size()):
		var p = platforms_data[i]
		create_platform(p.pos, p.size, "Platform" + str(i))
	
	print("✓ ", platforms_data.size(), " plataformas criadas")

func create_platform(pos: Vector2, size: Vector2, name: String):
	"""Função auxiliar para criar uma plataforma"""
	var platform = StaticBody2D.new()
	platform.name = name
	platform.position = pos
	
	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	shape.size = size
	collision.shape = shape
	
	platform.add_child(collision)
	add_child(platform)
	
	return platform

# ============================================
# CRIAÇÃO DE BACKGROUND
# ============================================
func create_background():
	"""Cria um fundo colorido"""
	var bg = ColorRect.new()
	bg.name = "Background"
	bg.color = Color(0.2, 0.3, 0.4)  # Azul escuro
	bg.size = get_viewport_rect().size
	bg.position = Vector2.ZERO
	bg.z_index = -10  # Atrás de tudo
	add_child(bg)
	print("✓ Background criado")

# ============================================
# FUNÇÕES AUXILIARES
# ============================================
func create_static_body(name: String, pos: Vector2, size: Vector2) -> StaticBody2D:
	"""Cria um StaticBody2D com colisão retangular"""
	var body = StaticBody2D.new()
	body.name = name
	body.position = pos
	
	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	shape.size = size
	collision.shape = shape
	
	body.add_child(collision)
	return body

func create_circle_body(name: String, pos: Vector2, radius: float) -> StaticBody2D:
	"""Cria um StaticBody2D com colisão circular"""
	var body = StaticBody2D.new()
	body.name = name
	body.position = pos
	
	var collision = CollisionShape2D.new()
	var shape = CircleShape2D.new()
	shape.radius = radius
	collision.shape = shape
	
	body.add_child(collision)
	return body

# ============================================
# EXEMPLO: Criar elementos dinamicamente
# ============================================
func create_dynamic_platforms(count: int):
	"""Cria plataformas de forma dinâmica baseada em parâmetros"""
	for i in range(count):
		var x = 200 + i * 250
		var y = 500 - i * 50  # Cada plataforma mais alta
		var w = 150 + i * 20  # Cada plataforma mais larga
		create_platform(Vector2(x, y), Vector2(w, 30), "DynamicPlatform" + str(i))

