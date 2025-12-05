extends CharacterBody2D

# ============================================
# PROPRIEDADES
# ============================================
@export var speed = 150 # Velocidade de movimento
@export var max_health = 50 # Vida máxima
@export var attack_damage = 10 # Dano do ataque
@export var attack_range = 50.0 # Alcance do ataque
@export var detection_range = 300.0 # Alcance de detecção do player
@export var attack_cooldown = 2.0 # Tempo entre ataques
@export var invincibility_time = 0.5 # Tempo de invencibilidade após dano

# ============================================
# VARIÁVEIS DE ESTADO
# ============================================
var player: Node2D = null
var health: int
var is_dead = false
var is_attacking = false
var is_hurt = false
var is_invincible = false
var can_attack = true
var can_move = true

# ============================================
# INICIALIZAÇÃO
# ============================================
func _ready():
	health = max_health
	
	# Procura o player na cena
	find_player()
	
	# Conecta área de ataque
	if has_node("AttackArea"):
		$AttackArea.body_entered.connect(_on_attack_area_body_entered)
	
	# Conecta área de detecção
	if has_node("DetectionArea"):
		$DetectionArea.body_entered.connect(_on_detection_area_body_entered)
		$DetectionArea.body_exited.connect(_on_detection_area_body_exited)

# ============================================
# LOOP PRINCIPAL
# ============================================
func _physics_process(delta):
	if is_dead:
		return
	
	# Atualiza referência do player se necessário
	if not is_instance_valid(player):
		find_player()
	
	# Comportamento do mob
	if player and can_move:
		chase_player(delta)
	
	# Animações
	update_animations()
	
	move_and_slide()

# ============================================
# COMPORTAMENTO
# ============================================
func find_player():
	# Procura o player na cena
	var parent = get_parent()
	if parent:
		# Tenta diferentes caminhos
		player = parent.get_node_or_null("Player")
		if not player:
			player = parent.get_node_or_null("player")
		if not player:
			# Procura no nó "Fase 1" se existir
			var fase = parent.get_node_or_null("Fase 1")
			if fase:
				player = fase.get_node_or_null("Player")
				if not player:
					player = fase.get_node_or_null("player")
		if not player:
			# Procura recursivamente
			player = find_player_recursive(parent)

func find_player_recursive(node: Node) -> Node2D:
	for child in node.get_children():
		if child.name == "Player" or child.name == "player":
			return child as Node2D
		var found = find_player_recursive(child)
		if found:
			return found
	return null

func chase_player(delta):
	if not is_instance_valid(player):
		return
	
	var direction = (player.position - position).normalized()
	var distance = position.distance_to(player.position)
	
	# Se está no alcance de ataque
	if distance <= attack_range and can_attack:
		attack_player()
		velocity = Vector2.ZERO
	# Se está no alcance de detecção, persegue
	elif distance <= detection_range:
		velocity = direction * speed
		# Vira o sprite na direção do movimento
		if $AnimatedSprite2D:
			$AnimatedSprite2D.flip_h = (direction.x < 0)
	else:
		# Para de se mover se o player está longe
		velocity = Vector2.ZERO

# ============================================
# SISTEMA DE ATAQUE
# ============================================
func attack_player():
	if not is_instance_valid(player) or not can_attack:
		return
	
	is_attacking = true
	can_move = false
	can_attack = false
	
	# Toca animação de ataque
	if $AnimatedSprite2D and $AnimatedSprite2D.sprite_frames.has_animation("attack"):
		$AnimatedSprite2D.play("attack")
	
	# Verifica se o player está na área de ataque
	if has_node("AttackArea"):
		var bodies = $AttackArea.get_overlapping_bodies()
		for body in bodies:
			if body.has_method("take_damage") and body.name == "Player":
				body.take_damage(attack_damage)
				break
	
	# Aguarda animação terminar
	if $AnimatedSprite2D:
		await $AnimatedSprite2D.animation_finished
	
	is_attacking = false
	can_move = true
	
	# Cooldown do ataque
	await get_tree().create_timer(attack_cooldown).timeout
	can_attack = true

# ============================================
# SISTEMA DE DANO
# ============================================
func take_damage(damage: int):
	if is_dead or is_invincible:
		return
	
	health -= damage
	health = max(0, health)
	
	print("Mob recebeu ", damage, " de dano. Vida: ", health, "/", max_health)
	
	if health <= 0:
		die()
	else:
		# Estado de dano
		is_hurt = true
		is_invincible = true
		
		# Efeito visual
		start_invincibility_flash()
		
		# Toca animação de dano
		if $AnimatedSprite2D and $AnimatedSprite2D.sprite_frames.has_animation("hurt"):
			$AnimatedSprite2D.play("hurt")
		
		# Aguarda animação
		await get_tree().create_timer(0.3).timeout
		is_hurt = false
		
		# Remove invencibilidade
		await get_tree().create_timer(invincibility_time - 0.3).timeout
		is_invincible = false
		stop_invincibility_flash()

func start_invincibility_flash():
	if not is_invincible:
		return
	
	var tween = create_tween()
	tween.set_loops()
	tween.tween_property($AnimatedSprite2D, "modulate:a", 0.3, 0.1)
	tween.tween_property($AnimatedSprite2D, "modulate:a", 1.0, 0.1)

func stop_invincibility_flash():
	var tween = create_tween()
	tween.tween_property($AnimatedSprite2D, "modulate:a", 1.0, 0.1)
	if $AnimatedSprite2D:
		$AnimatedSprite2D.modulate.a = 1.0

func die():
	is_dead = true
	can_move = false
	can_attack = false
	
	# Toca animação de morte
	if $AnimatedSprite2D and $AnimatedSprite2D.sprite_frames.has_animation("dead"):
		$AnimatedSprite2D.play("dead")
		await $AnimatedSprite2D.animation_finished
	
	# Remove o mob após um tempo
	await get_tree().create_timer(1.0).timeout
	queue_free()
	
	print("Mob morreu!")

# ============================================
# SISTEMA DE ANIMAÇÕES
# ============================================
func update_animations():
	if not $AnimatedSprite2D:
		return
	
	if is_dead:
		if $AnimatedSprite2D.animation != "dead":
			if $AnimatedSprite2D.sprite_frames.has_animation("dead"):
				$AnimatedSprite2D.play("dead")
		return
	
	if is_hurt:
		if $AnimatedSprite2D.animation != "hurt":
			if $AnimatedSprite2D.sprite_frames.has_animation("hurt"):
				$AnimatedSprite2D.play("hurt")
		return
	
	if is_attacking:
		if $AnimatedSprite2D.animation != "attack":
			if $AnimatedSprite2D.sprite_frames.has_animation("attack"):
				$AnimatedSprite2D.play("attack")
		return
	
	# Animação de caminhada
	if abs(velocity.x) > 0 or abs(velocity.y) > 0:
		if $AnimatedSprite2D.animation != "walk":
			$AnimatedSprite2D.play("walk")
	else:
		# Animação de idle se disponível
		if $AnimatedSprite2D.sprite_frames.has_animation("idle"):
			if $AnimatedSprite2D.animation != "idle":
				$AnimatedSprite2D.play("idle")
		else:
			$AnimatedSprite2D.stop()

# ============================================
# DETECÇÃO DE COLISÃO
# ============================================
func _on_attack_area_body_entered(body):
	"""Chamado quando algo entra na área de ataque"""
	if body.has_method("take_damage") and body.name == "Player":
		if can_attack:
			attack_player()

func _on_detection_area_body_entered(body):
	"""Chamado quando o player entra na área de detecção"""
	if body.name == "Player":
		player = body

func _on_detection_area_body_exited(body):
	"""Chamado quando o player sai da área de detecção"""
	if body.name == "Player":
		# Continua perseguindo por um tempo, depois para
		pass
