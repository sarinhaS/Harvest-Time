# 💻 Criar Tudo com Código (Sem Interface Gráfica)

Este guia mostra como criar elementos do jogo usando apenas código GDScript, sem precisar da interface gráfica do Godot.

---

## 🎯 Método 1: Criar Elementos via Script (Recomendado)

### Criar Chão Programaticamente

Você pode criar o chão diretamente no script da cena principal:

```gdscript
# main.gd (criar este arquivo)
extends Node

func _ready():
	create_ground()

func create_ground():
	# Cria o StaticBody2D
	var ground = StaticBody2D.new()
	ground.name = "Ground"
	ground.position = Vector2(0, 700)
	
	# Adiciona à cena
	$Fase 1.add_child(ground)
	
	# Cria o CollisionShape2D
	var collision = CollisionShape2D.new()
	
	# Cria a forma retangular
	var shape = RectangleShape2D.new()
	shape.size = Vector2(2000, 50)
	
	# Atribui a forma ao CollisionShape2D
	collision.shape = shape
	
	# Adiciona o CollisionShape2D ao Ground
	ground.add_child(collision)
```

### Criar Player Programaticamente

```gdscript
# main.gd
extends Node

func _ready():
	create_ground()
	create_player()

func create_player():
	# Carrega a cena do player
	var player_scene = load("res://player.tscn")
	var player = player_scene.instantiate()
	
	# Define posição inicial
	player.position = Vector2(400, 500)
	
	# Adiciona à cena
	$Fase 1.add_child(player)
```

### Criar Múltiplos Elementos

```gdscript
# main.gd
extends Node

func _ready():
	create_ground()
	create_platforms()
	create_enemies()

func create_ground():
	var ground = StaticBody2D.new()
	ground.name = "Ground"
	ground.position = Vector2(0, 700)
	$Fase 1.add_child(ground)
	
	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	shape.size = Vector2(2000, 50)
	collision.shape = shape
	ground.add_child(collision)

func create_platforms():
	# Plataforma 1
	var platform1 = StaticBody2D.new()
	platform1.name = "Platform1"
	platform1.position = Vector2(300, 500)
	$Fase 1.add_child(platform1)
	
	var col1 = CollisionShape2D.new()
	var shape1 = RectangleShape2D.new()
	shape1.size = Vector2(200, 30)
	col1.shape = shape1
	platform1.add_child(col1)
	
	# Plataforma 2
	var platform2 = StaticBody2D.new()
	platform2.name = "Platform2"
	platform2.position = Vector2(600, 400)
	$Fase 1.add_child(platform2)
	
	var col2 = CollisionShape2D.new()
	var shape2 = RectangleShape2D.new()
	shape2.size = Vector2(200, 30)
	col2.shape = shape2
	platform2.add_child(col2)

func create_enemies():
	# Carrega cena do mob
	var mob_scene = load("res://mob.tscn")
	
	# Cria 3 inimigos
	for i in range(3):
		var mob = mob_scene.instantiate()
		mob.position = Vector2(200 + i * 300, 600)
		$Fase 1.add_child(mob)
```

---

## 🎯 Método 2: Editar Arquivos .tscn Diretamente

Os arquivos `.tscn` são arquivos de texto! Você pode editá-los diretamente.

### Estrutura de um arquivo .tscn

```gdscript
[gd_scene load_steps=2 format=3]

[ext_resource type="Script" path="res://script.gd" id="1"]

[node name="NodeName" type="NodeType"]
script = ExtResource("1")

[node name="ChildNode" type="ChildType" parent="."]
```

### Exemplo: Criar Chão Editando main.tscn

```gdscript
[gd_scene load_steps=2 format=3 uid="uid://cw5321flxo81g"]

[ext_resource type="PackedScene" uid="uid://b2yxg1k3ms47p" path="res://player.tscn" id="1_0xm2m"]
[ext_resource type="PackedScene" uid="uid://bfj1r7pqrysjd" path="res://mob.tscn" id="2_h2yge"]

[sub_resource type="RectangleShape2D" id="RectangleShape2D_ground"]
size = Vector2(2000, 50)

[node name="Main" type="Node"]

[node name="Fase 1" type="Node" parent="."]

[node name="Ground" type="StaticBody2D" parent="Fase 1"]
position = Vector2(0, 700)

[node name="CollisionShape2D" type="CollisionShape2D" parent="Fase 1/Ground"]
shape = SubResource("RectangleShape2D_ground")

[node name="Mob" parent="Fase 1" instance=ExtResource("2_h2yge")]

[node name="Player" parent="Fase 1" instance=ExtResource("1_0xm2m")]
```

---

## 🛠️ Script Completo para Criar Tudo

Aqui está um script completo que cria toda a cena programaticamente:

```gdscript
# main.gd
extends Node

func _ready():
	create_ground()
	create_player()
	create_enemies()
	create_platforms()

func create_ground():
	"""Cria o chão principal"""
	var ground = StaticBody2D.new()
	ground.name = "Ground"
	ground.position = Vector2(0, 700)
	
	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	shape.size = Vector2(2000, 50)
	collision.shape = shape
	
	ground.add_child(collision)
	$Fase 1.add_child(ground)

func create_player():
	"""Cria o player"""
	var player_scene = load("res://player.tscn")
	var player = player_scene.instantiate()
	player.position = Vector2(400, 500)
	player.name = "Player"
	$Fase 1.add_child(player)

func create_enemies():
	"""Cria inimigos"""
	var mob_scene = load("res://mob.tscn")
	
	var positions = [
		Vector2(200, 600),
		Vector2(500, 600),
		Vector2(800, 600)
	]
	
	for i in range(positions.size()):
		var mob = mob_scene.instantiate()
		mob.position = positions[i]
		mob.name = "Mob" + str(i)
		$Fase 1.add_child(mob)

func create_platforms():
	"""Cria plataformas flutuantes"""
	var platforms = [
		{"pos": Vector2(300, 500), "size": Vector2(200, 30)},
		{"pos": Vector2(600, 400), "size": Vector2(200, 30)},
		{"pos": Vector2(900, 550), "size": Vector2(150, 30)}
	]
	
	for i in range(platforms.size()):
		var platform = StaticBody2D.new()
		platform.name = "Platform" + str(i)
		platform.position = platforms[i].pos
		
		var collision = CollisionShape2D.new()
		var shape = RectangleShape2D.new()
		shape.size = platforms[i].size
		collision.shape = shape
		
		platform.add_child(collision)
		$Fase 1.add_child(platform)
```

---

## 📝 Como Usar

### Opção 1: Adicionar Script à Cena Principal

1. Abra `main.tscn` no Godot
2. Selecione o nó raiz `Main`
3. No Inspector, clique no ícone de script (📜)
4. Selecione **Attach Script**
5. Crie `main.gd` com o código acima
6. O código será executado quando a cena carregar

### Opção 2: Editar main.tscn Diretamente

1. Abra `main.tscn` em um editor de texto
2. Adicione o chão manualmente editando o arquivo
3. Use a estrutura mostrada acima

### Opção 3: Criar Tudo do Zero

```gdscript
# scene.gd - Cria uma cena completamente nova
extends Node2D

func _ready():
	# Cria tudo programaticamente
	setup_scene()

func setup_scene():
	# Chão
	var ground = create_static_body("Ground", Vector2(0, 700), Vector2(2000, 50))
	add_child(ground)
	
	# Player
	var player_scene = load("res://player.tscn")
	var player = player_scene.instantiate()
	player.position = Vector2(400, 500)
	add_child(player)
	
	# Inimigos
	for i in range(3):
		var mob_scene = load("res://mob.tscn")
		var mob = mob_scene.instantiate()
		mob.position = Vector2(200 + i * 300, 600)
		add_child(mob)

func create_static_body(name: String, pos: Vector2, size: Vector2) -> StaticBody2D:
	"""Função auxiliar para criar StaticBody2D com colisão"""
	var body = StaticBody2D.new()
	body.name = name
	body.position = pos
	
	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	shape.size = size
	collision.shape = shape
	
	body.add_child(collision)
	return body
```

---

## 🎨 Criar Sprites Programaticamente

```gdscript
func create_sprite_with_texture(path: String, pos: Vector2):
	"""Cria um sprite com textura"""
	var sprite = Sprite2D.new()
	var texture = load(path)
	sprite.texture = texture
	sprite.position = pos
	return sprite

# Uso
var player_sprite = create_sprite_with_texture("res://assets/Idle.png", Vector2(400, 500))
add_child(player_sprite)
```

---

## 🎯 Criar AnimatedSprite2D Programaticamente

```gdscript
func create_animated_sprite(frames_path: String, pos: Vector2):
	"""Cria um AnimatedSprite2D"""
	var sprite = AnimatedSprite2D.new()
	var frames = load(frames_path)  # Carrega SpriteFrames resource
	sprite.sprite_frames = frames
	sprite.position = pos
	sprite.play("walk")
	return sprite
```

---

## 🔧 Vantagens de Criar com Código

✅ **Versionamento**: Fácil de versionar no Git
✅ **Reproduzível**: Mesmo código sempre produz o mesmo resultado
✅ **Dinâmico**: Pode criar elementos baseados em condições
✅ **Reutilizável**: Funções podem ser usadas múltiplas vezes
✅ **Testável**: Mais fácil de testar e debugar

---

## 📋 Exemplo Completo: Cena Totalmente Programática

```gdscript
# game_scene.gd
extends Node2D

@export var ground_y: float = 700
@export var ground_width: float = 2000
@export var ground_height: float = 50

func _ready():
	create_world()

func create_world():
	create_ground()
	create_player()
	create_enemies()
	create_platforms()
	create_background()

func create_ground():
	var ground = StaticBody2D.new()
	ground.name = "Ground"
	ground.position = Vector2(0, ground_y)
	
	var collision = CollisionShape2D.new()
	var shape = RectangleShape2D.new()
	shape.size = Vector2(ground_width, ground_height)
	collision.shape = shape
	
	ground.add_child(collision)
	add_child(ground)

func create_player():
	var player_scene = load("res://player.tscn")
	var player = player_scene.instantiate()
	player.position = Vector2(400, ground_y - 100)
	player.name = "Player"
	add_child(player)

func create_enemies():
	var mob_scene = load("res://mob.tscn")
	var count = 3
	
	for i in range(count):
		var mob = mob_scene.instantiate()
		mob.position = Vector2(200 + i * 300, ground_y - 50)
		mob.name = "Mob" + str(i)
		add_child(mob)

func create_platforms():
	var platforms_data = [
		{"x": 300, "y": 500, "w": 200, "h": 30},
		{"x": 600, "y": 400, "w": 200, "h": 30},
		{"x": 900, "y": 550, "w": 150, "h": 30}
	]
	
	for i in range(platforms_data.size()):
		var p = platforms_data[i]
		var platform = StaticBody2D.new()
		platform.name = "Platform" + str(i)
		platform.position = Vector2(p.x, p.y)
		
		var collision = CollisionShape2D.new()
		var shape = RectangleShape2D.new()
		shape.size = Vector2(p.w, p.h)
		collision.shape = shape
		
		platform.add_child(collision)
		add_child(platform)

func create_background():
	# Exemplo: criar um ColorRect como fundo
	var bg = ColorRect.new()
	bg.name = "Background"
	bg.color = Color(0.2, 0.3, 0.4)  # Azul escuro
	bg.size = get_viewport_rect().size
	bg.position = Vector2.ZERO
	# Move para trás (z_index negativo)
	bg.z_index = -10
	add_child(bg)
```

---

## 🚀 Como Aplicar

1. **Crie o arquivo `main.gd`** na raiz do projeto
2. **Adicione o script ao nó `Main`** em `main.tscn`:
   - Selecione o nó `Main`
   - No Inspector, clique no ícone de script
   - Selecione `main.gd`
3. **Execute o jogo** - tudo será criado automaticamente!

---

## 💡 Dicas

- Use `@export` para tornar variáveis editáveis no Inspector
- Crie funções auxiliares para código reutilizável
- Use arrays/dicionários para dados de configuração
- Comente seu código para facilitar manutenção

---

**Agora você pode criar tudo com código! 🎮💻**

