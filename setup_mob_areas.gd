# Script auxiliar para adicionar áreas de colisão ao mob programaticamente

extends CharacterBody2D

func setup_areas():
	"""Adiciona áreas de colisão ao mob se não existirem"""
	
	# Área de Ataque (AttackArea)
	if not has_node("AttackArea"):
		var attack_area = Area2D.new()
		attack_area.name = "AttackArea"
		add_child(attack_area)
		
		var attack_collision = CollisionShape2D.new()
		var attack_shape = CircleShape2D.new()
		attack_shape.radius = 50.0  # Alcance de ataque
		attack_collision.shape = attack_shape
		attack_collision.position = Vector2(0, 0)
		attack_area.add_child(attack_collision)
		
		# Conecta sinal
		attack_area.body_entered.connect(_on_attack_area_body_entered)
		print("Mob AttackArea criada!")
	
	# Área de Detecção (DetectionArea)
	if not has_node("DetectionArea"):
		var detection_area = Area2D.new()
		detection_area.name = "DetectionArea"
		add_child(detection_area)
		
		var detection_collision = CollisionShape2D.new()
		var detection_shape = CircleShape2D.new()
		detection_shape.radius = 300.0  # Alcance de detecção
		detection_collision.shape = detection_shape
		detection_collision.position = Vector2(0, 0)
		detection_area.add_child(detection_collision)
		
		# Conecta sinais
		detection_area.body_entered.connect(_on_detection_area_body_entered)
		detection_area.body_exited.connect(_on_detection_area_body_exited)
		print("Mob DetectionArea criada!")

func _on_attack_area_body_entered(body):
	"""Chamado quando algo entra na área de ataque"""
	if body.has_method("take_damage") and body.name == "Player":
		if has_method("attack_player"):
			attack_player()

func _on_detection_area_body_entered(body):
	"""Chamado quando o player entra na área de detecção"""
	if body.name == "Player":
		if has_method("set_player"):
			set_player(body)

func _on_detection_area_body_exited(body):
	"""Chamado quando o player sai da área de detecção"""
	if body.name == "Player":
		# Lógica opcional quando player sai
		pass

