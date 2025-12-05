# 🎮 Guia Completo: Implementação de Sistema de Combate

Este guia mostra como configurar todas as funcionalidades de combate, dano e movimentação no Godot IDE.

---

## 📋 Checklist de Implementação

### ✅ Scripts Criados
- [x] `player.gd` - Sistema completo de player
- [x] `mob.gd` - Sistema completo de mob
- [x] `projectile.gd` - Sistema de projétil atualizado

### 🔧 Configurações Necessárias no Godot

---

## 🎯 Passo 1: Atualizar player.tscn

### 1.1 Adicionar Animações Faltantes

1. Abra `player.tscn` no Godot
2. Selecione o nó `AnimatedSprite2D`
3. No Inspector, clique no recurso `SpriteFrames`
4. No painel inferior, você verá o editor de animações

#### Adicionar Animação "idle":
1. Clique em "Add Animation" → nomeie como `idle`
2. Clique em "Add frames from sprite sheet"
3. Selecione `assets/Idle.png`
4. Configure os frames (se for spritesheet) ou adicione como frame único
5. Velocidade: 3.0
6. Loop: true

#### Adicionar Animação "jump":
1. Adicione nova animação `jump`
2. Adicione `assets/Jump.png` como frame
3. Velocidade: 5.0
4. Loop: false

#### Adicionar Animação "death":
1. Adicione nova animação `death`
2. Adicione `assets/K.O..png` como frame
3. Velocidade: 3.0
4. Loop: false

#### Renomear Animação "hit":
- A animação "hit" já existe, certifique-se de que está configurada corretamente

### 1.2 Adicionar Área de Dano (HurtArea)

1. Selecione o nó raiz `CharacterBody2D`
2. Clique direito → **Add Child Node**
3. Adicione `Area2D` e renomeie para `HurtArea`
4. Com `HurtArea` selecionado:
   - No Inspector, vá para **Node** (aba ao lado de Inspector)
   - Conecte o sinal `body_entered` ao método `_on_hurt_area_body_entered` do script
5. Adicione `CollisionShape2D` como filho de `HurtArea`
6. Configure a forma:
   - Clique em **Shape** → **New RectangleShape2D**
   - Ajuste o tamanho para cobrir o corpo do player (ex: 40x60)
   - Posicione para cobrir o player

### 1.3 Adicionar Área de Ataque (AttackArea) - Opcional

1. Adicione outro `Area2D` como filho do `CharacterBody2D`
2. Renomeie para `AttackArea`
3. Configure da mesma forma que `HurtArea`
4. Esta área será usada para ataque corpo a corpo
5. Posicione na frente do player (onde o ataque acontece)

---

## 🎯 Passo 2: Atualizar mob.tscn

### 2.1 Converter Mob para CharacterBody2D

1. Abra `mob.tscn`
2. Selecione o nó raiz `RigidBody2D`
3. **Não é possível converter diretamente**, então:
   - Crie um novo `CharacterBody2D` como raiz
   - Mova todos os filhos para o novo nó
   - Delete o `RigidBody2D` antigo
   - Ou edite o arquivo `.tscn` diretamente mudando `RigidBody2D` para `CharacterBody2D`

### 2.2 Adicionar Animações do Mob

Selecione `AnimatedSprite2D` do mob e adicione:

#### Animação "attack":
1. Adicione animação `attack`
2. Use `assets/Green_Slime/Attack_1.png`, `Attack_2.png`, `Attack_3.png`
3. Configure como spritesheet ou frames individuais
4. Velocidade: 6.0
5. Loop: false

#### Animação "hurt":
1. Adicione animação `hurt`
2. Use `assets/Green_Slime/Hurt.png`
3. Velocidade: 5.0
4. Loop: false

#### Animação "dead":
1. Adicione animação `dead`
2. Use `assets/Green_Slime/Dead.png`
3. Velocidade: 3.0
4. Loop: false

#### Animação "idle":
1. Adicione animação `idle` (opcional)
2. Use `assets/Green_Slime/Idle.png`
3. Velocidade: 3.0
4. Loop: true

### 2.3 Adicionar Áreas do Mob

#### Área de Ataque (AttackArea):
1. Adicione `Area2D` como filho do mob
2. Renomeie para `AttackArea`
3. Adicione `CollisionShape2D` com forma circular ou retangular
4. Configure para detectar quando o player está perto
5. Conecte sinal `body_entered` ao método `_on_attack_area_body_entered`

#### Área de Detecção (DetectionArea):
1. Adicione outro `Area2D` como filho do mob
2. Renomeie para `DetectionArea`
3. Adicione `CollisionShape2D` maior que a área de ataque
4. Configure para detectar o player à distância
5. Conecte sinais `body_entered` e `body_exited`

---

## 🎯 Passo 3: Configurar Colisões

### 3.1 Configurar Layers de Colisão

1. Vá em **Project** → **Project Settings**
2. Aba **Layer Names** → **2D Physics**
3. Configure as camadas:
   - Layer 1: Player
   - Layer 2: Enemies
   - Layer 3: Projectiles
   - Layer 4: Ground

### 3.2 Configurar Collision Layers e Masks

#### No Player:
- **Collision Layer**: Marque Layer 1 (Player)
- **Collision Mask**: Marque Layer 4 (Ground)
- **HurtArea**:
  - **Collision Layer**: Desmarque tudo
  - **Collision Mask**: Marque Layer 2 (Enemies)
- **AttackArea**:
  - **Collision Layer**: Desmarque tudo
  - **Collision Mask**: Marque Layer 2 (Enemies)

#### No Mob:
- **Collision Layer**: Marque Layer 2 (Enemies)
- **Collision Mask**: Marque Layer 4 (Ground)
- **AttackArea**:
  - **Collision Layer**: Desmarque tudo
  - **Collision Mask**: Marque Layer 1 (Player)
- **DetectionArea**:
  - **Collision Layer**: Desmarque tudo
  - **Collision Mask**: Marque Layer 1 (Player)

#### No Projétil:
- **Collision Layer**: Marque Layer 3 (Projectiles)
- **Collision Mask**: Marque Layer 2 (Enemies)

---

## 🎯 Passo 4: Testar o Sistema

### 4.1 Testar Player
- ✅ Movimento horizontal (A/D)
- ✅ Pulo (W)
- ✅ Ataque com projétil (E)
- ✅ Receber dano de mobs
- ✅ Animação de morte quando vida = 0

### 4.2 Testar Mob
- ✅ Persegue o player quando detectado
- ✅ Ataca o player quando próximo
- ✅ Recebe dano de projéteis
- ✅ Animação de morte
- ✅ Remove-se da cena após morte

### 4.3 Testar Projétil
- ✅ Dispara na direção correta
- ✅ Causa dano ao mob
- ✅ Remove-se após colisão

---

## 🔧 Ajustes de Balanceamento

### No Inspector do Player:
- **Max Health**: 100 (padrão)
- **Attack Damage**: 25 (padrão)
- **Attack Cooldown**: 0.5 segundos
- **Invincibility Time**: 1.0 segundo

### No Inspector do Mob:
- **Max Health**: 50 (padrão)
- **Attack Damage**: 10 (padrão)
- **Speed**: 150
- **Attack Range**: 50 pixels
- **Detection Range**: 300 pixels
- **Attack Cooldown**: 2.0 segundos

---

## 🐛 Solução de Problemas

### Player não recebe dano:
- ✅ Verifique se `HurtArea` está configurada
- ✅ Verifique se o sinal está conectado
- ✅ Verifique se o mob tem método `deal_damage` ou está causando dano diretamente

### Mob não persegue player:
- ✅ Verifique se `DetectionArea` está configurada
- ✅ Verifique se o mob encontra o player no `_ready()`
- ✅ Verifique se o mob é `CharacterBody2D` (não `RigidBody2D`)

### Projétil não causa dano:
- ✅ Verifique se o projétil tem `set_damage()` chamado
- ✅ Verifique se o mob tem método `take_damage()`
- ✅ Verifique layers de colisão

### Animações não funcionam:
- ✅ Verifique se os nomes das animações estão corretos
- ✅ Verifique se as animações existem no `SpriteFrames`
- ✅ Use `has_animation()` antes de tocar animações

---

## 📝 Notas Importantes

1. **Mob precisa ser CharacterBody2D**: O script atualizado usa `move_and_slide()`, então o mob precisa ser `CharacterBody2D`, não `RigidBody2D`.

2. **Áreas de Colisão**: As áreas (`HurtArea`, `AttackArea`) devem ter `CollisionShape2D` configurado para funcionar.

3. **Sinais Conectados**: Certifique-se de que todos os sinais estão conectados corretamente.

4. **Layers de Colisão**: Configure as layers corretamente para evitar colisões indesejadas.

---

**Boa sorte com a implementação! 🎮**

