# ⚡ Correção Rápida - Player Não Funciona

## 🔧 Passos para Corrigir

### 1. Verificar Inputs (IMPORTANTE!)

1. Abra o Godot
2. Vá em **Project** → **Project Settings** → **Input Map**
3. Verifique se existem estas ações:
   - `mover_direita` (D)
   - `mover_esquerda` (A)  
   - `mover_cima` (W)
   - `atacar` (E)
4. Se não existirem, adicione-as clicando em "Add New Action"

### 2. Ajustar Posição do Player

1. Abra `main.tscn`
2. Selecione o nó `Player`
3. No Inspector, ajuste a **Position**:
   - **X**: 400 (centro da tela)
   - **Y**: 500 (acima do chão que está em Y=700)

### 3. Ajustar Posição do Chão

1. Em `main.tscn`, selecione `Ground`
2. No Inspector, ajuste a **Position**:
   - **X**: 0
   - **Y**: 700
3. Selecione o `CollisionShape2D` dentro de `Ground`
4. No Inspector, ajuste a **Position**:
   - **X**: 0 (ou 1000 para centralizar)
   - **Y**: 0
5. Verifique se a **Shape** está configurada (RectangleShape2D com tamanho)

### 4. Verificar AnimatedSprite2D

1. Abra `player.tscn`
2. Selecione `AnimatedSprite2D`
3. No Inspector, verifique:
   - **Sprite Frames** está atribuído
   - **Animation** está definida (ex: "walk")
   - **Playing** está marcado (ou será tocado pelo script)

### 5. Testar

1. Execute o jogo (F5)
2. Pressione **D** - player deve se mover para direita
3. Pressione **A** - player deve se mover para esquerda
4. Pressione **W** - player deve pular (se estiver no chão)
5. Pressione **E** - player deve atacar

### 6. Verificar Console

Ao executar, verifique o console (Output) para:
- Mensagens de debug do player
- Erros
- Se as animações foram encontradas

---

## 🐛 Se Ainda Não Funcionar

### Opção A: Resetar Player

1. Em `main.tscn`, selecione `Player`
2. No Inspector, ajuste:
   - **Position**: X=400, Y=500
   - **Scale**: X=1, Y=1 (remover escala 2x2 se existir)

### Opção B: Verificar Script

1. Abra `player.tscn`
2. Selecione o nó raiz `CharacterBody2D`
3. No Inspector, verifique se o script `player.gd` está anexado
4. Se não estiver, clique no ícone de script e anexe `player.gd`

### Opção C: Recriar AnimatedSprite2D

1. Em `player.tscn`, delete o `AnimatedSprite2D` atual
2. Adicione novo `AnimatedSprite2D`
3. Configure:
   - **Sprite Frames**: New SpriteFrames
   - Adicione animação "walk" com frames Walk1-10.png
   - **Scale**: 0.5, 0.5 (ou ajuste conforme necessário)

---

## ✅ Checklist Final

- [ ] Inputs configurados no Project Settings
- [ ] Player posicionado acima do chão (Y < 700)
- [ ] Ground posicionado corretamente (Y = 700)
- [ ] CollisionShape2D do Ground configurado
- [ ] CollisionShape2D do Player configurado
- [ ] AnimatedSprite2D tem SpriteFrames
- [ ] SpriteFrames tem animação "walk"
- [ ] Script player.gd está anexado
- [ ] Console mostra mensagens de debug

---

**Execute o jogo e verifique o console para ver as mensagens de debug!**

