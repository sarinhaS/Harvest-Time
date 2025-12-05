# 🏗️ Como Criar um Container de Colisão para o Chão

Este guia mostra como criar um chão com colisão no Godot IDE passo a passo.

---

## 📋 Método 1: Criar Chão na Cena Principal (main.tscn)

### Passo 1: Abrir a Cena Principal
1. No **FileSystem** (painel inferior esquerdo), clique duas vezes em `main.tscn`
2. A cena será aberta no editor

### Passo 2: Selecionar o Nó Pai
1. No painel **Scene** (esquerdo), selecione o nó `Fase 1`
2. Este será o pai do nosso chão

### Passo 3: Adicionar StaticBody2D
1. Clique com **botão direito** no nó `Fase 1`
2. Selecione **Add Child Node** (ou pressione `Ctrl+A`)
3. Na janela de busca, digite `StaticBody2D`
4. Selecione **StaticBody2D** e clique em **Create**
5. O nó será adicionado como filho de `Fase 1`

### Passo 4: Renomear o Nó
1. Com o `StaticBody2D` selecionado, pressione `F2` ou clique duas vezes no nome
2. Renomeie para `Ground` (ou `Chao`)

### Passo 5: Configurar Posição do Chão
1. Com o nó `Ground` selecionado, vá para o **Inspector** (painel direito)
2. Na seção **Transform**, ajuste a **Position**:
   - **X**: `0` (ou o valor desejado)
   - **Y**: `700` (ajuste conforme o tamanho da sua tela)
   - **Nota**: Valores maiores de Y = mais abaixo na tela

### Passo 6: Adicionar CollisionShape2D
1. Clique com **botão direito** no nó `Ground`
2. Selecione **Add Child Node**
3. Procure por `CollisionShape2D` e adicione
4. O nó `CollisionShape2D` será filho de `Ground`

### Passo 7: Criar a Forma de Colisão
1. Com o `CollisionShape2D` selecionado, vá para o **Inspector**
2. Na propriedade **Shape**, você verá `[empty]`
3. Clique no dropdown ao lado de **Shape**
4. Selecione **New RectangleShape2D**

### Passo 8: Ajustar Tamanho do Retângulo
1. Com o `CollisionShape2D` ainda selecionado, você verá um retângulo verde na viewport
2. No **Inspector**, expanda a propriedade **Shape** (clique na setinha)
3. Ajuste o **Size**:
   - **X**: `2000` (largura do chão - ajuste conforme necessário)
   - **Y**: `50` (altura do chão)
4. **Alternativa**: Você pode arrastar as bordas do retângulo verde diretamente na viewport

### Passo 9: Visualizar o Chão (Opcional)
1. Na viewport, você verá um retângulo verde representando a área de colisão
2. Para ver melhor, ajuste o zoom da viewport (scroll do mouse)
3. O retângulo verde indica a área onde haverá colisão

---

## 📋 Método 2: Criar Chão como Cena Separada (Recomendado para Reutilização)

### Passo 1: Criar Nova Cena
1. No **FileSystem**, clique com botão direito na pasta raiz
2. Selecione **New Scene**
3. Escolha **2D Scene**
4. Salve como `ground.tscn` (ou `chao.tscn`)

### Passo 2: Configurar Nó Raiz
1. Selecione o nó `Node2D` (raiz)
2. No **Inspector**, altere o tipo para `StaticBody2D`
3. Renomeie para `Ground`

### Passo 3: Adicionar CollisionShape2D
1. Adicione um `CollisionShape2D` como filho de `Ground`
2. Configure a forma como `RectangleShape2D`
3. Ajuste o tamanho conforme necessário

### Passo 4: Instanciar na Cena Principal
1. Abra `main.tscn`
2. Selecione o nó `Fase 1`
3. No **FileSystem**, arraste `ground.tscn` para dentro de `Fase 1` na árvore de cena
4. Ajuste a posição no **Inspector**

---

## 🎨 Personalização do Chão

### Adicionar Sprite Visual (Opcional)
Se você quiser que o chão tenha uma aparência visual:

1. Adicione um nó `Sprite2D` ou `AnimatedSprite2D` como filho de `Ground`
2. Configure a textura/sprite
3. Ajuste a posição e escala para corresponder ao `CollisionShape2D`

### Usar TileMap (Para Chão Mais Complexo)
1. Adicione um nó `TileMap` como filho de `Ground`
2. Configure os tiles
3. O `TileMap` já tem colisão integrada (configure nas camadas de tiles)

---

## ⚙️ Configurações Avançadas

### Ajustar Propriedades do StaticBody2D
No **Inspector**, com `Ground` selecionado, você pode ajustar:

- **Physics Material**: Para adicionar atrito, bounce, etc.
- **Collision Layer**: Em qual camada de colisão o chão está
- **Collision Mask**: Com quais camadas o chão colide

### Ajustar Propriedades do CollisionShape2D
- **Disabled**: Desabilita a colisão (útil para debug)
- **One Way Collision**: Permite passar por baixo mas não por cima

---

## 🧪 Testar a Colisão

### Verificar se Está Funcionando
1. Execute o jogo (F5)
2. O player deve:
   - ✅ Cair devido à gravidade
   - ✅ Parar quando tocar o chão
   - ✅ Poder pular quando estiver no chão

### Debug Visual
1. No menu superior, vá em **Debug** → **Visible Collision Shapes**
2. Isso mostra todas as formas de colisão durante a execução
3. Útil para verificar se as colisões estão configuradas corretamente

---

## 🔧 Solução de Problemas

### Player Atravessa o Chão
- ✅ Verifique se o `CollisionShape2D` tem uma forma definida (não está `[empty]`)
- ✅ Verifique se o player é `CharacterBody2D` (não `Area2D`)
- ✅ Verifique se o player tem um `CollisionShape2D` próprio
- ✅ Verifique se ambos estão na mesma camada de colisão

### Player Não Cai
- ✅ Verifique se a gravidade está implementada no script do player
- ✅ Verifique se o player está usando `move_and_slide()` no `_physics_process`

### Chão Não Aparece na Viewport
- ✅ O retângulo verde só aparece quando o `CollisionShape2D` está selecionado
- ✅ Verifique se o `CollisionShape2D` tem uma forma definida
- ✅ Ajuste o zoom da viewport (scroll do mouse)

---

## 📝 Checklist

- [ ] `StaticBody2D` criado e renomeado para `Ground`
- [ ] Posição do chão configurada (Y apropriado)
- [ ] `CollisionShape2D` adicionado como filho de `Ground`
- [ ] Forma `RectangleShape2D` criada
- [ ] Tamanho do retângulo ajustado (largura e altura)
- [ ] Chão posicionado corretamente na cena
- [ ] Teste realizado - player para no chão

---

## 💡 Dicas

1. **Tamanho do Chão**: 
   - Largura: Geralmente maior que a tela (ex: 2000px)
   - Altura: 30-50px é suficiente para um chão

2. **Posicionamento**:
   - Y = 0 é o topo da tela
   - Y aumenta conforme desce
   - Para uma tela de 720px de altura, Y = 700 coloca o chão quase no fundo

3. **Múltiplas Plataformas**:
   - Crie múltiplos `StaticBody2D` com `CollisionShape2D` para diferentes plataformas
   - Cada um pode ter tamanho e posição diferentes

4. **Camadas de Colisão**:
   - Use camadas diferentes para chão, plataformas, obstáculos, etc.
   - Configure no **Project Settings** → **Layer Names** → **2D Physics**

---

**Pronto! Seu chão com colisão está configurado! 🎮**

