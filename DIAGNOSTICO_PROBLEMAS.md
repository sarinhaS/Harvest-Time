# 🔍 Diagnóstico de Problemas - Player Não Se Move

## Problemas Comuns e Soluções

### 1. Animações Não Funcionam

**Sintomas:**
- Sprites não animam quando pressiona botões
- Personagem fica estático

**Possíveis Causas:**
1. AnimatedSprite2D não está configurado corretamente
2. SpriteFrames não tem animações
3. Animação não está sendo tocada

**Solução:**
1. Abra `player.tscn` no Godot
2. Selecione o nó `AnimatedSprite2D`
3. Verifique se o recurso `SpriteFrames` está atribuído
4. Clique no recurso `SpriteFrames` para abrir o editor
5. Verifique se as animações `walk`, `attack`, `hit` existem
6. Certifique-se de que cada animação tem pelo menos 1 frame

### 2. Movimento Não Funciona

**Sintomas:**
- Personagem não se move ao pressionar A/D
- Personagem não pula ao pressionar W

**Possíveis Causas:**
1. Inputs não estão configurados
2. Player não está detectando o chão
3. CharacterBody2D não está configurado corretamente

**Solução:**

#### Verificar Inputs:
1. Vá em **Project** → **Project Settings** → **Input Map**
2. Verifique se existem as ações:
   - `mover_direita` (tecla D)
   - `mover_esquerda` (tecla A)
   - `mover_cima` (tecla W)
   - `atacar` (tecla E)
3. Se não existirem, adicione-as

#### Verificar Chão:
1. Abra `main.tscn`
2. Verifique se existe um `StaticBody2D` chamado `Ground`
3. Verifique se o `Ground` tem um `CollisionShape2D`
4. Verifique se a forma do `CollisionShape2D` está configurada
5. Ajuste a posição do `Ground` para que o player comece acima dele

#### Verificar Player:
1. Abra `player.tscn`
2. Verifique se o nó raiz é `CharacterBody2D` (não `Area2D` ou `RigidBody2D`)
3. Verifique se existe um `CollisionShape2D` como filho
4. Verifique se a forma do `CollisionShape2D` está configurada

### 3. Player Não Detecta Chão

**Sintomas:**
- Player cai infinitamente
- Pulo não funciona
- `is_on_floor()` sempre retorna false

**Solução:**
1. Verifique se o `Ground` está na mesma camada de colisão que o player
2. Verifique se o `CollisionShape2D` do player está posicionado corretamente
3. Ajuste a posição inicial do player para que esteja acima do chão
4. No Inspector do `CharacterBody2D`, verifique:
   - **Collision Layer**: Deve ter pelo menos uma camada marcada
   - **Collision Mask**: Deve ter a camada do chão marcada

### 4. Teste Rápido

Adicione este código temporário no `_ready()` do player para debug:

```gdscript
func _ready():
	# ... código existente ...
	
	# DEBUG - Remove depois
	print("=== DEBUG PLAYER ===")
	print("AnimatedSprite2D existe: ", has_node("AnimatedSprite2D"))
	if has_node("AnimatedSprite2D"):
		print("SpriteFrames existe: ", $AnimatedSprite2D.sprite_frames != null)
		if $AnimatedSprite2D.sprite_frames:
			print("Animações disponíveis: ", $AnimatedSprite2D.sprite_frames.get_animation_names())
	print("Posição inicial: ", position)
	print("Screen size: ", screen_size)
```

### 5. Verificar no Console

Quando executar o jogo, verifique o console (Output) para:
- Mensagens de erro
- Mensagens de debug
- Se o player está sendo inicializado

### 6. Checklist Rápido

- [ ] Player é `CharacterBody2D`
- [ ] Player tem `CollisionShape2D` configurado
- [ ] Ground existe e tem `CollisionShape2D` configurado
- [ ] Inputs estão configurados no Project Settings
- [ ] AnimatedSprite2D existe e tem SpriteFrames
- [ ] SpriteFrames tem animação "walk"
- [ ] Player está posicionado acima do chão
- [ ] Camadas de colisão estão configuradas corretamente

---

## Solução Rápida: Recriar Player

Se nada funcionar, tente:

1. **Criar novo CharacterBody2D:**
   - Delete o player atual
   - Crie novo `CharacterBody2D`
   - Adicione `AnimatedSprite2D` como filho
   - Adicione `CollisionShape2D` como filho
   - Anexe o script `player.gd`

2. **Configurar AnimatedSprite2D:**
   - Selecione `AnimatedSprite2D`
   - No Inspector, clique em **Sprite Frames** → **New SpriteFrames**
   - Adicione animação "walk" com os frames Walk1-10.png
   - Configure velocidade e loop

3. **Configurar CollisionShape2D:**
   - Selecione `CollisionShape2D`
   - No Inspector, clique em **Shape** → **New CapsuleShape2D**
   - Ajuste tamanho e posição

---

**Execute o jogo e verifique o console para mensagens de debug!**

