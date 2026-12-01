# Convenções de Código

Este documento define como escrevemos e organizamos o código e os assets dos personagens deste mod de **Rivals of Aether**. O objetivo é que qualquer pessoa consiga abrir qualquer personagem do repositório e entender rapidamente onde as coisas estão e como funcionam.

Os scripts são escritos em **GML** (GameMaker Language), seguindo a API do jogo.

>Quando uma convenção não cobrir um caso, siga o estilo do código que já existe ao redor e, se necessário, atualize este documento.

---

## Sumário

1. [Regras gerais](#1-regras-gerais)
2. [Nomenclatura](#2-nomenclatura)
3. [Estrutura dos arquivos](#3-estrutura-dos-arquivos)
4. [Golpes (attacks)](#4-golpes-attacks)
5. [Valores de balanceamento](#5-valores-de-balanceamento)
6. [Performance e estabilidade](#6-performance-e-estabilidade)
7. [Assets](#7-assets)
8. [Git e commits](#8-git-e-commits)
9. [Revisão de código](#9-revisão-de-código)
10. [Documentação por personagem](#10-documentação-por-personagem)

---

## 1. Regras gerais

- **Identificadores em inglês, `snake_case`**, como a API do jogo (`has_hit`, `window_timer`, `set_hitbox_value`).
- **Comentários em português**
- **Indentação:** 4 espaços.
- **Chaves sempre**, mesmo em `if` de uma linha.
- **Uma instrução por linha.**
- **Linhas com até ~100 caracteres.** Quebre condições longas em várias linhas.
- **Sem números mágicos:** valores de balanceamento ou de lógica recebem nomes.
- **Sem código comentado em commits.** Se algo não serve mais, apague: o Git guarda o código antigo.
- **Sem `print`/debug esquecido** em código que vai para a branch principal.

### Exemplo

```gml
// Ruim
if (state_timer > 14 && vsp < -3.2) { vsp = -9.1; }

// Bom
if (state_timer > dash_cancel_frame && vsp < jump_cancel_threshold) {
    vsp = jump_cancel_speed;
}
```

### Condições longas

```gml
// Ruim
if (attack == AT_FSPECIAL && window == 2 && window_timer > 3 && !has_hit && free) { ... }

// Bom
var is_fspecial_active = (attack == AT_FSPECIAL && window == 2);
var can_cancel = (window_timer > 3 && !has_hit && free);

if (is_fspecial_active && can_cancel) {
    ...
}
```

---

## 2. Nomenclatura

| O quê | Convenção | Exemplo |
|---|---|---|
| Variáveis e funções | `snake_case` | `dash_speed`, `can_fast_fall` |
| Booleanos | prefixo `is_`, `can_`, `has_` | `is_charging`, `can_double_jump` |
| Variáveis customizadas do personagem | prefixo curto do personagem | `ptA_charge_level` |
| Temporizadores | sufixo `_timer` | `special_timer` |
| Valores de balanceamento | sufixo descritivo | `nspecial_proj_speed`, `uair_damage` |
| Variáveis locais | declaradas com `var`, nome curto e claro | `var dir = spr_dir;` |
| Constantes do projeto | `MAIÚSCULAS` com `_` | `PTA_MAX_CHARGE` |

### Prefixo do personagem

Toda variável **customizada** (que não faz parte da API do jogo) usa um prefixo curto e único do personagem. Isso:

- facilita encontrar tudo do personagem com uma busca (`ptA_`);
- deixa claro, ao ler o código, o que é do jogo e o que é do mod.

Defina o prefixo de cada personagem no README dele:

| Personagem | Prefixo |
|---|---|
| PersonagemA | `ptA_` |
| PersonagemB | `ptB_` |

### Nomes que descrevem intenção

Prefira nomes que dizem **o que significa**, não **como é calculado**.

```gml
// Ruim
var t = get_gameplay_time() - ptA_x;

// Bom
var time_since_last_hit = get_gameplay_time() - ptA_last_hit_time;
```

---

## 3. Estrutura dos arquivos

Ver arquivo de estruturas nessa mesma pasta



### `init.gml`

- Só **declarações e valores iniciais**. Nenhuma lógica.
- Organizado em seções com cabeçalho fixo.

```gml
// ===== MOVIMENTO =====
walk_speed = 3.2;
dash_speed = 7;

// ===== PULO =====
jump_speed = 10;
double_jump_speed = 9;

// ===== VARIÁVEIS CUSTOMIZADAS =====
ptA_charge_level = 0;
ptA_last_hit_time = 0;
```

### `update.gml`

- Lógica que roda todo frame, dividida em blocos pequenos e comentados por tema.
- Se passar de ~150 linhas, separe em funções ou em arquivos menores.

```gml
// --- cooldowns ---
if (ptA_special_cooldown > 0) {
    ptA_special_cooldown--;
}

// --- carga ---
if (ptA_charge_level > 0 && !is_charging) {
    ptA_charge_level = max(0, ptA_charge_level - ptA_charge_decay);
}
```

### Um golpe por arquivo

Cada golpe fica em seu próprio arquivo, com o nome do golpe (`jab.gml`, `ftilt.gml`, `nspecial.gml`). Assim os diffs ficam pequenos e conflitos entre pessoas diminuem.

---

## 4. Golpes (attacks)

Mantenha **a mesma ordem de declaração em todos os golpes**:

1. `set_attack_value` (categoria, sprite, hurtbox)
2. `set_window_value` (por janela, em ordem)
3. `set_hitbox_value` (por hitbox, em ordem)

```gml
// ftilt.gml

// --- Atributos gerais ---
set_attack_value(AT_FTILT, AG_CATEGORY, 2);
set_attack_value(AT_FTILT, AG_SPRITE, sprite_get("ftilt"));
set_attack_value(AT_FTILT, AG_HURTBOX_SPRITE, sprite_get("ftilt_hurt"));

// --- Janela 1: startup ---
set_window_value(AT_FTILT, 1, AG_WINDOW_LENGTH, 8);
set_window_value(AT_FTILT, 1, AG_WINDOW_ANIM_FRAMES, 2);

// --- Janela 2: ativo ---
set_window_value(AT_FTILT, 2, AG_WINDOW_LENGTH, 4);
set_window_value(AT_FTILT, 2, AG_WINDOW_ANIM_FRAMES, 1);

// --- Janela 3: endlag ---
set_window_value(AT_FTILT, 3, AG_WINDOW_LENGTH, 14);
set_window_value(AT_FTILT, 3, AG_WINDOW_ANIM_FRAMES, 2);

// --- Hitbox 1 ---
set_hitbox_value(AT_FTILT, 1, HG_DAMAGE, 7);
set_hitbox_value(AT_FTILT, 1, HG_BASE_KNOCKBACK, 6);
set_hitbox_value(AT_FTILT, 1, HG_KNOCKBACK_SCALING, 0.7);
```

### Regras para golpes

- **Comente o propósito de cada janela** (startup, ativo, endlag, etc.).
- **Numere janelas e hitboxes em ordem**, sem pular números.
- Se um golpe tem lógica própria (movimento, projétil, cancel), ela fica em um arquivo ou bloco separado da declaração dos valores.
- **Documente o frame data** (startup / ativo / endlag) no README do personagem e atualize-o sempre que mudar os valores.

---

## 5. Valores de balanceamento

Números que afetam o balanceamento (dano, knockback, velocidade, tamanho de hitbox, duração de janela) ficam **declarados em um lugar só e com nome**, não espalhados na lógica.

```gml
// init.gml
nspecial_proj_speed = 8;
nspecial_proj_lifetime = 60;
nspecial_max_charge = 90;
```

```gml
// nspecial.gml
proj.hsp = nspecial_proj_speed * spr_dir;
proj.lifetime = nspecial_proj_lifetime;
```

Vantagens:

- fica fácil ajustar o balanceamento mexendo em um ponto;
- diffs de balanceamento ficam claros no histórico;
- dá para conferir todos os números de um personagem rapidamente.

---

## 6. Performance e estabilidade

- **Declare variáveis locais com `var`** para não vazar valores para a instância do jogador.
- **Não crie instâncias sem controle** (`instance_create`, projéteis, efeitos). Sempre saiba quando e onde elas são destruídas.
- **Evite buscas pesadas todo frame** (`with` ou loops sobre vários objetos no `update`). Guarde o resultado em variável e atualize só quando necessário.
- **Inicialize tudo no `init.gml`.** Variável usada em outro script sem ter sido inicializada é fonte comum de erro.
- **Verifique a existência de valores** quando eles puderem não estar definidos (por exemplo, dados de outro jogador ou de um objeto que pode ter sido destruído).
- **Teste os casos de borda:** morrer durante um golpe, ser atingido na janela de startup, trocar de estado no meio de uma animação, sair do palco.

---

## 7. Assets

### Nomes de arquivos

- **Minúsculas, sem espaços e sem acentos.**
- Nome descreve a ação ou o objeto: `dair`, `nspecial_proj`, `idle`.
- Segue o padrão exigido pelo jogo para spritesheets (nome + indicação da quantidade de frames). **Confira o número de frames ao exportar.**

```
sprites/
├── idle_strip8.png
├── walk_strip6.png
├── ftilt_strip4.png
└── nspecial_proj_strip3.png
```

### Sons

- Nomes claros e com prefixo `sfx_` para efeitos, `mus_` para músicas.
- Exemplos: `sfx_ftilt_hit.ogg`, `sfx_jump.ogg`.

### Arte-fonte

- Arquivos de trabalho (`.aseprite`, `.psd`) ficam em `source/`, dentro da pasta do personagem, preferencialmente com **Git LFS**, ou fora do repositório.
- Nunca suba assets de terceiros sem confirmar que a licença permite e sem registrar o crédito em [`CREDITS.md`](CREDITS.md).
- **Não suba sprites, sons ou músicas originais do jogo base** no repositório.

---

## 8. Git e commits

### Branches

- `main`: sempre estável e testada.
- `dev`: integração do trabalho em andamento.
- Branches de trabalho: `char/<personagem>/<feature>`.

```
char/personagem-a/ftilt
char/personagem-b/especial-lateral
fix/personagem-a/hitbox-uair
```

### Mensagens de commit

Formato: `tipo(escopo): descrição curta no imperativo`.

| Tipo | Uso |
|---|---|
| `feat` | nova funcionalidade (golpe, mecânica) |
| `fix` | correção de bug |
| `balance` | mudança de números de balanceamento |
| `art` | sprites, animações, efeitos visuais |
| `sfx` | sons e músicas |
| `refactor` | reorganização sem mudar comportamento |
| `docs` | documentação |
| `chore` | tarefas de manutenção (scripts, .gitignore) |

Exemplos:

```
feat(personagemA): adiciona ftilt
fix(personagemB): corrige hitbox do uair
balance(personagemA): reduz dano do nspecial de 9 para 8
art(personagemA): adiciona spritesheet do dair
docs(personagemB): atualiza frame data
```

### Boas práticas

- **Commits pequenos**, com uma mudança lógica cada.
- **Separe commits de balanceamento dos de lógica**, para poder reverter só os números.
- **Commits de arte são pesados** (binários): descreva bem o que mudou.
- **Não misture personagens** no mesmo commit, a menos que a mudança seja realmente compartilhada.
- Consulte o histórico de um personagem com:

```bash
git log -- characters/PersonagemA
```

### Releases e tags

- Uma tag por versão de cada personagem: `personagemA-v0.2`, `personagemB-v1.0`.
- Mantenha a versão do `config.ini` sincronizada com a tag.
- Anexe à release o `.zip` somente daquele personagem.

---

## 9. Revisão de código

Checklist para quem abre e para quem revisa um pull request:

- [ ] Segue as convenções de nome e estrutura
- [ ] Variáveis customizadas usam o prefixo do personagem
- [ ] Sem números mágicos novos
- [ ] Sem código comentado, `print` ou debug esquecido
- [ ] Testado no jogo (sem erros no console)
- [ ] Casos de borda testados (morte durante o golpe, troca de estado, etc.)
- [ ] Assets com nomes e formato corretos
- [ ] Créditos e licenças de assets de terceiros registrados
- [ ] README e frame data do personagem atualizados

### Como dar e receber revisão

- Comente o **porquê**, não só o quê.
- Separe o que é **obrigatório** do que é **sugestão**.
- Mudanças de balanceamento devem ser discutidas com a equipe antes de ir para `main`.

---

## 10. Documentação por personagem

Cada personagem tem um `README.md` com, no mínimo:

```markdown
# Nome do Personagem

Descrição curta e conceito.

## Prefixo de variáveis
`ptA_`

## Moveset
| Golpe | Startup | Ativo | Endlag | Dano | Notas |
|---|---|---|---|---|---|
| Jab | 4 | 2 | 10 | 3 | ... |

## Mecânicas especiais
Descrição das mecânicas próprias (carga, marcas, estados, etc.).

## Status
- [x] Jab, tilts
- [ ] Aéreos
- [ ] Especiais

## Créditos
Arte, código e sons específicos deste personagem.
```

Mantenha o frame data e o status atualizados junto com o código: documentação desatualizada é pior que nenhuma.

---

## Histórico deste documento

| Data | Mudança |
|---|---|
| 2026-12-01 | Versão inicial |
