extends CharacterBody2D

# ============================================
# PROPRIEDADES DE MOVIMENTO
# ============================================
@export var speed = 250 # Velocidade de movimento horizontal
@export var jump_velocity = -400 # Força do pulo (negativo = para cima)
@export var gravity = 980 # Força da gravidade

# ============================================
# PROPRIEDADES DE COMBATE
# ============================================
@export var max_health = 100 # Vida máxima
@export var attack_cooldown = 0.5 # Tempo entre ataques
@export var attack_damage = 25 # Dano do ataque corpo a corpo
@export var projectile_scene: PackedScene # Cena do projétil
@export var invincibility_time = 1.0 # Tempo de invencibilidade após tomar dano

# ============================================
# VARIÁVEIS DE ESTADO
# ============================================
var screen_size # Tamanho da tela
var health: int # Vida atual
var can_attack = true # Controla se pode atacar
var is_attacking = false # Controla se está atacando
var is_hurt = false # Controla se está recebendo dano
var is_dead = false # Controla se está morto
var is_invincible = false # Controla invencibilidade
var can_move = true # Controla se pode se mover

# ============================================
# INICIALIZAÇÃO
# ============================================
func _ready():
	screen_size = get_viewport_rect().size
	# Ajusta posição inicial para estar acima do chão
	# Se o chão está em Y=700, o player deve começar em Y menor (ex: 500-600)
	if position.y == 0 or position.y > 600:
		position = Vector2(screen_size.x / 2, 500)  # Centro horizontal, acima do chão
	health = max_health
	
	# Verifica se AnimatedSprite2D existe
	if not has_node("AnimatedSprite2D"):
		push_error("AnimatedSprite2D não encontrado no player!")
		return
	
	# Garante que a animação inicial seja tocada
	if $AnimatedSprite2D.sprite_frames:
		if $AnimatedSprite2D.sprite_frames.has_animation("walk"):
			$AnimatedSprite2D.play("walk")
		elif $AnimatedSprite2D.sprite_frames.has_animation("idle"):
			$AnimatedSprite2D.play("idle")
	
	# Carrega a cena do projétil se não foi definida no editor
	if not projectile_scene:
		projectile_scene = load("res://projectile.tscn")
	
	# Conecta área de detecção de dano
	if has_node("HurtArea"):
		$HurtArea.body_entered.connect(_on_hurt_area_body_entered)
	
	# Conecta área de ataque corpo a corpo
	if has_node("AttackArea"):
		$AttackArea.body_entered.connect(_on_attack_area_body_entered)
	
	print("Player inicializado - Posição: ", position)
	print("AnimatedSprite2D existe: ", has_node("AnimatedSprite2D"))
	if has_node("AnimatedSprite2D"):
		print("SpriteFrames existe: ", $AnimatedSprite2D.sprite_frames != null)
		if $AnimatedSprite2D.sprite_frames:
			var anims = $AnimatedSprite2D.sprite_frames.get_animation_names()
			print("Animações disponíveis: ", anims)

# ============================================
# LOOP PRINCIPAL
# ============================================
func _physics_process(delta):
	if is_dead:
		return
	
	# Verifica se AnimatedSprite2D existe
	if not has_node("AnimatedSprite2D"):
		return
	
	# Aplica gravidade
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		# Reseta velocidade Y quando no chão para evitar acúmulo
		if velocity.y > 0:
			velocity.y = 0
	
	# Processa pulo
	if Input.is_action_just_pressed("mover_cima") and is_on_floor() and can_move:
		velocity.y = jump_velocity
	
	# Processa movimento horizontal
	if can_move:
		var horizontal_input = 0
		if Input.is_action_pressed("mover_direita"):
			horizontal_input += 1
			if has_node("AnimatedSprite2D"):
				$AnimatedSprite2D.flip_h = false
		if Input.is_action_pressed("mover_esquerda"):
			horizontal_input -= 1
			if has_node("AnimatedSprite2D"):
				$AnimatedSprite2D.flip_h = true
		
		velocity.x = horizontal_input * speed
	else:
		velocity.x = 0
	
	# Processa ataque
	if Input.is_action_just_pressed("atacar") and can_attack and not is_attacking and not is_hurt:
		attack()
	
	# Animações
	update_animations()
	
	# Move o personagem
	move_and_slide()
	
	# Limita posição dentro da tela
	position.x = clamp(position.x, 0, screen_size.x)

# ============================================
# SISTEMA DE ANIMAÇÕES
# ============================================
func update_animations():
	if not has_node("AnimatedSprite2D") or not $AnimatedSprite2D.sprite_frames:
		return
	
	var sprite = $AnimatedSprite2D
	var current_anim = sprite.animation
	
	if is_dead:
		if sprite.sprite_frames.has_animation("death"):
			if current_anim != "death":
				sprite.play("death")
		return
	
	if is_hurt:
		if sprite.sprite_frames.has_animation("hit"):
			if current_anim != "hit":
				sprite.play("hit")
		return
	
	if is_attacking:
		# Durante o ataque, não muda a animação
		# A animação de ataque já está sendo tocada na função attack()
		return
	
	# Animações de movimento
	if not is_on_floor():
		# No ar - animação de pulo ou walk
		if sprite.sprite_frames.has_animation("jump"):
			if current_anim != "jump":
				sprite.play("jump")
		elif sprite.sprite_frames.has_animation("walk"):
			if current_anim != "walk":
				sprite.play("walk")
	elif abs(velocity.x) > 0.1:
		# Movendo horizontalmente
		if sprite.sprite_frames.has_animation("walk"):
			# Sempre toca walk quando está se movendo
			# Isso garante que a animação continue após atacar
			if current_anim != "walk" or sprite.animation == "":
				sprite.play("walk")
	else:
		# Parado
		if sprite.sprite_frames.has_animation("idle"):
			if current_anim != "idle" or sprite.animation == "":
				sprite.play("idle")
		else:
			# Se não tem idle, para a animação apenas se estiver tocando algo
			if sprite.animation != "":
				sprite.stop()

# ============================================
# SISTEMA DE ATAQUE
# ============================================
func attack():
	if not projectile_scene:
		return
	
	can_attack = false
	is_attacking = true
	can_move = false
	
	# Cria o projétil
	var projectile = projectile_scene.instantiate()
	get_parent().add_child(projectile)
	
	# Define posição e direção do projétil
	var direction = 1 if not $AnimatedSprite2D.flip_h else -1
	projectile.position = position + Vector2(direction * 30, 0)
	projectile.set_direction(direction)
	projectile.set_damage(attack_damage)
	
	# Toca animação de ataque
	if has_node("AnimatedSprite2D") and $AnimatedSprite2D.sprite_frames:
		if $AnimatedSprite2D.sprite_frames.has_animation("attack"):
			$AnimatedSprite2D.play("attack")
			
			# Calcula duração da animação
			var frame_count = $AnimatedSprite2D.sprite_frames.get_frame_count("attack")
			var anim_speed = $AnimatedSprite2D.sprite_frames.get_animation_speed("attack")
			# Duração aproximada: número de frames / velocidade
			# Cada frame tem duração padrão de 1.0, então dividimos pela velocidade
			var attack_duration = (frame_count * 1.0) / anim_speed
			
			# Aguarda a animação terminar
			await get_tree().create_timer(attack_duration).timeout
			
			# Para a animação
			if $AnimatedSprite2D.animation == "attack":
				$AnimatedSprite2D.stop()
	
	# Ataque corpo a corpo (se houver área de ataque)
	if has_node("AttackArea"):
		check_melee_attack()
	
	# Reseta estado de ataque
	is_attacking = false
	can_move = true
	
	# Força atualização da animação após ataque terminar
	# Isso garante que a animação de walk seja retomada
	update_animations()
	
	# Cooldown do ataque
	await get_tree().create_timer(attack_cooldown).timeout
	can_attack = true

func check_melee_attack():
	# Verifica se há inimigos na área de ataque corpo a corpo
	var bodies = $AttackArea.get_overlapping_bodies()
	for body in bodies:
		if body.has_method("take_damage") and body != self:
			body.take_damage(attack_damage)

# ============================================
# SISTEMA DE DANO
# ============================================
func take_damage(damage: int):
	if is_dead or is_invincible:
		return
	
	health -= damage
	health = max(0, health)
	
	print("Player recebeu ", damage, " de dano. Vida: ", health, "/", max_health)
	
	if health <= 0:
		die()
	else:
		# Estado de dano
		is_hurt = true
		is_invincible = true
		can_move = false
		
		# Efeito visual de invencibilidade (piscar)
		start_invincibility_flash()
		
		# Aguarda animação de dano
		await get_tree().create_timer(0.3).timeout
		is_hurt = false
		can_move = true
		
		# Remove invencibilidade
		await get_tree().create_timer(invincibility_time - 0.3).timeout
		is_invincible = false
		stop_invincibility_flash()

func start_invincibility_flash():
	# Faz o sprite piscar durante invencibilidade
	if not is_invincible:
		return
	
	var tween = create_tween()
	tween.set_loops()
	tween.tween_property($AnimatedSprite2D, "modulate:a", 0.3, 0.1)
	tween.tween_property($AnimatedSprite2D, "modulate:a", 1.0, 0.1)

func stop_invincibility_flash():
	# Restaura opacidade normal
	var tween = create_tween()
	tween.tween_property($AnimatedSprite2D, "modulate:a", 1.0, 0.1)
	$AnimatedSprite2D.modulate.a = 1.0

func die():
	is_dead = true
	can_move = false
	can_attack = false
	
	# Toca animação de morte
	if $AnimatedSprite2D.sprite_frames.has_animation("death"):
		$AnimatedSprite2D.play("death")
		await $AnimatedSprite2D.animation_finished
	
	print("Player morreu!")
	# Aqui você pode adicionar lógica de game over, respawn, etc.

func heal(amount: int):
	"""Cura o player"""
	health = min(health + amount, max_health)
	print("Player curado! Vida: ", health, "/", max_health)

# ============================================
# DETECÇÃO DE COLISÃO
# ============================================
func _on_hurt_area_body_entered(body):
	"""Chamado quando algo entra na área de dano do player"""
	if body.has_method("deal_damage"):
		body.deal_damage(self)

func _on_attack_area_body_entered(body):
	"""Chamado quando algo entra na área de ataque corpo a corpo"""
	# Usado para ataque corpo a corpo
	pass
