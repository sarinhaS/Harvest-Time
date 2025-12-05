# Script auxiliar para adicionar áreas de colisão ao player programaticamente
# Execute este script uma vez ou adicione ao _ready() do player

extends CharacterBody2D

func setup_areas():
	"""Adiciona áreas de colisão ao player se não existirem"""
	
	# Área de Dano (HurtArea)
	if not has_node("HurtArea"):
		var hurt_area = Area2D.new()
		hurt_area.name = "HurtArea"
		add_child(hurt_area)
		
		var hurt_collision = CollisionShape2D.new()
		var hurt_shape = RectangleShape2D.new()
		hurt_shape.size = Vector2(40, 60)  # Ajuste conforme necessário
		hurt_collision.shape = hurt_shape
		hurt_collision.position = Vector2(0, 0)  # Ajuste posição
		hurt_area.add_child(hurt_collision)
		
		# Conecta sinal
		hurt_area.body_entered.connect(_on_hurt_area_body_entered)
		print("HurtArea criada!")
	
	# Área de Ataque (AttackArea) - Opcional
	if not has_node("AttackArea"):
		var attack_area = Area2D.new()
		attack_area.name = "AttackArea"
		add_child(attack_area)
		
		var attack_collision = CollisionShape2D.new()
		var attack_shape = RectangleShape2D.new()
		attack_shape.size = Vector2(60, 40)  # Área de ataque corpo a corpo
		attack_collision.shape = attack_shape
		attack_collision.position = Vector2(30, 0)  # Na frente do player
		attack_area.add_child(attack_collision)
		
		# Conecta sinal
		attack_area.body_entered.connect(_on_attack_area_body_entered)
		print("AttackArea criada!")

func _on_hurt_area_body_entered(body):
	"""Chamado quando algo entra na área de dano"""
	if body.has_method("deal_damage"):
		body.deal_damage(self)

func _on_attack_area_body_entered(body):
	"""Chamado quando algo entra na área de ataque"""
	# Usado para ataque corpo a corpo
	pass

