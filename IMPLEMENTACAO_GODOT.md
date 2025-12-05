# Passo a Passo: Implementação no Godot IDE

Este documento explica como implementar as funcionalidades de movimentação, gravidade e disparo de projéteis no Godot.

## 📋 Pré-requisitos

- Godot 4.4 instalado
- Projeto Harvest-Time aberto no Godot

---

## 🎮 Passo 1: Converter Player para CharacterBody2D

### 1.1 Abrir a cena do Player
1. No **FileSystem** (painel inferior esquerdo), clique duas vezes em `player.tscn`
2. A cena do player será aberta no editor

### 1.2 Alterar o tipo do nó raiz
1. No **Scene** (painel esquerdo), selecione o nó `Area2D` (raiz)
2. No **Inspector** (painel direito), você verá as propriedades do nó
3. **Não é possível alterar o tipo diretamente no Inspector**
4. **Solução**: O arquivo `player.tscn` já foi atualizado para usar `CharacterBody2D`

### 1.3 Verificar a mudança
1. Feche e reabra o arquivo `player.tscn` se necessário
2. O nó raiz agora deve aparecer como `CharacterBody2D` no painel Scene

---

## ⚙️ Passo 2: Configurar o Script do Player

### 2.1 Verificar o script
1. Com o `CharacterBody2D` selecionado, verifique no **Inspector** que o script `player.gd` está anexado
2. Se não estiver, clique no ícone de script (📜) ao lado do nó e selecione `player.gd`

### 2.2 Configurar a cena do projétil no Inspector
1. Com o `CharacterBody2D` selecionado, role até a propriedade **Projectile Scene** no Inspector
2. Clique no campo ao lado de `projectile_scene`
3. Selecione `projectile.tscn` do menu dropdown
4. **Alternativa**: Arraste `projectile.tscn` do FileSystem para o campo `projectile_scene`

### 2.3 Ajustar parâmetros (opcional)
No Inspector, você pode ajustar:
- **Speed**: Velocidade de movimento horizontal (padrão: 250)
- **Jump Velocity**: Força do pulo (padrão: -400, negativo = para cima)
- **Gravity**: Força da gravidade (padrão: 980)
- **Attack Cooldown**: Tempo entre ataques em segundos (padrão: 0.5)

---

## 🎯 Passo 3: Criar a Cena do Projétil

### 3.1 Criar novo arquivo de cena
1. No **FileSystem**, clique com botão direito na pasta raiz
2. Selecione **New Scene**
3. Escolha **2D Scene**
4. Salve como `projectile.tscn` na raiz do projeto

### 3.2 Configurar o nó raiz
1. Selecione o nó `Node2D` (raiz)
2. No Inspector, altere o tipo para `Area2D`
3. Renomeie para `Projectile`

### 3.3 Adicionar AnimatedSprite2D
1. Clique com botão direito no nó `Projectile`
2. Selecione **Add Child Node**
3. Procure por `AnimatedSprite2D` e adicione
4. No Inspector:
   - **Scale**: X = 0.3, Y = 0.3
   - **Sprite Frames**: Clique em "New SpriteFrames"

### 3.4 Configurar SpriteFrames
1. Clique no recurso `SpriteFrames` no Inspector
2. No painel inferior, você verá o editor de animações
3. Renomeie a animação padrão para `default`
4. Adicione os frames:
   - Clique em "Add frames from sprite sheet"
   - Selecione `assets/Attack_3.png`
   - Configure as regiões (4 frames de 256x256 cada)
5. Ajuste a velocidade da animação para 10.0

### 3.5 Adicionar CollisionShape2D
1. Adicione um nó `CollisionShape2D` como filho de `Projectile`
2. No Inspector, clique em **Shape** → **New RectangleShape2D**
3. Ajuste o tamanho para X = 32, Y = 32

### 3.6 Conectar o script
1. Selecione o nó `Projectile`
2. Clique no ícone de script (📜) ao lado do nó
3. Selecione **Attach Script**
4. Escolha `projectile.gd` (já criado)
5. Marque **Path** como `res://projectile.gd`

### 3.7 Conectar sinal de colisão
1. Selecione o nó `Projectile`
2. No Inspector, vá para a aba **Node** (ao lado de Inspector)
3. Encontre o sinal `body_entered`
4. Clique duas vezes nele
5. Selecione o próprio nó `Projectile` como target
6. Escolha o método `_on_body_entered`

---

## 🏗️ Passo 4: Adicionar Chão na Cena Principal

### 4.1 Abrir a cena principal
1. Abra `main.tscn` no FileSystem

### 4.2 Adicionar StaticBody2D
1. Selecione o nó `Fase 1`
2. Clique com botão direito → **Add Child Node**
3. Procure por `StaticBody2D` e adicione
4. Renomeie para `Ground`

### 4.3 Configurar posição do chão
1. Selecione `Ground`
2. No Inspector, ajuste a **Position**:
   - X = 0
   - Y = 700 (ajuste conforme necessário para sua tela)

### 4.4 Adicionar CollisionShape2D ao chão
1. Adicione um nó `CollisionShape2D` como filho de `Ground`
2. No Inspector, clique em **Shape** → **New RectangleShape2D**
3. Ajuste o tamanho:
   - Width = 2000 (ou o tamanho desejado)
   - Height = 50

---

## 🎨 Passo 5: Configurar Inputs (Verificar)

### 5.1 Verificar inputs existentes
1. Vá em **Project** → **Project Settings**
2. Clique na aba **Input Map**
3. Verifique se existem as seguintes ações:
   - `mover_direita` (tecla D)
   - `mover_esquerda` (tecla A)
   - `mover_cima` (tecla W) - usado para pular
   - `atacar` (tecla E)

### 5.2 Adicionar inputs faltantes (se necessário)
1. Se algum input não existir, clique em **Add New Action**
2. Digite o nome da ação
3. Clique no **+** ao lado da ação
4. Pressione a tecla desejada

---

## 🧪 Passo 6: Testar a Implementação

### 6.1 Executar o jogo
1. Pressione **F5** ou clique no botão **Play** (▶️)
2. Selecione `main.tscn` como cena principal (se solicitado)

### 6.2 Testar movimentação
- **A/D**: Mover para esquerda/direita
- **W**: Pular (apenas quando estiver no chão)
- **E**: Atacar (disparar projétil)

### 6.3 Verificar comportamento
- ✅ Personagem cai devido à gravidade
- ✅ Personagem para no chão
- ✅ Pulo funciona quando no chão
- ✅ Projétil é disparado na direção correta
- ✅ Projétil se move e desaparece após um tempo

---

## 🔧 Passo 7: Ajustes Finais (Opcional)

### 7.1 Ajustar posição inicial do player
1. Abra `main.tscn`
2. Selecione o nó `Player`
3. No Inspector, ajuste a **Position** para que o player comece acima do chão

### 7.2 Ajustar parâmetros de física
1. Abra `player.tscn`
2. Selecione o `CharacterBody2D`
3. No Inspector, ajuste:
   - **Speed**: Se o movimento estiver muito rápido/lento
   - **Jump Velocity**: Se o pulo estiver muito alto/baixo
   - **Gravity**: Se a queda estiver muito rápida/lenta

### 7.3 Melhorar animações
1. No `AnimatedSprite2D` do player, você pode adicionar:
   - Animação de `idle` (quando parado)
   - Animação de `jump` (quando pulando)
   - Ajustar velocidades das animações

---

## 📝 Notas Importantes

1. **CharacterBody2D vs Area2D**: 
   - `CharacterBody2D` é necessário para física e detecção de chão
   - `Area2D` não detecta colisões com `move_and_slide()`

2. **Gravidade**: 
   - A gravidade é aplicada manualmente no código
   - O Godot não aplica gravidade automática em `CharacterBody2D`

3. **Projéteis**:
   - Os projéteis são instanciados dinamicamente
   - Eles se auto-destroem após o tempo de vida ou ao sair da tela

4. **Colisões**:
   - Certifique-se de que o chão tenha um `CollisionShape2D`
   - O player precisa de um `CollisionShape2D` para detectar o chão

---

## 🐛 Solução de Problemas

### Player não cai
- Verifique se o player é `CharacterBody2D` e não `Area2D`
- Verifique se há um chão com `CollisionShape2D` na cena

### Pulo não funciona
- Verifique se o input `mover_cima` está configurado
- Verifique se o player está realmente no chão (pode precisar ajustar a posição inicial)

### Projétil não aparece
- Verifique se `projectile_scene` está configurado no Inspector do player
- Verifique se `projectile.tscn` existe e está configurado corretamente

### Projétil não se move
- Verifique se o script `projectile.gd` está anexado
- Verifique se a direção está sendo definida corretamente

---

## ✅ Checklist Final

- [ ] Player convertido para `CharacterBody2D`
- [ ] Script `player.gd` atualizado e anexado
- [ ] Cena `projectile.tscn` criada e configurada
- [ ] Script `projectile.gd` anexado ao projétil
- [ ] Chão adicionado na cena principal
- [ ] Inputs configurados no Project Settings
- [ ] Projétil configurado no Inspector do player
- [ ] Testes realizados e funcionando

---

**Boa sorte com seu jogo! 🎮**

