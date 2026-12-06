var atk = AT_UTILT; // Guarda o identificador do ataque de tilt frontal para configurar seus dados abaixo.
var num = 1; // Começa pelo índice 1, usado pelo jogo para identificar a primeira janela e a primeira hitbox.

set_attack_value(atk, AG_SPRITE, sprite_get("utilt")); // Busca o sprite de animação "ftilt" e o define como visual deste ataque.
set_attack_value(atk, AG_HURTBOX_SPRITE, sprite_get("utilt_hurt")); // Busca o sprite "ftilt_hurt" e o define como visual da hurtbox durante o ataque.

// Startup: fase inicial do golpe, antes de a hitbox ficar ativa.
set_window_value(atk, num, AG_WINDOW_LENGTH, 8); // Faz a janela 1 durar 1 frame do jogo.
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1); // Configura 1 quadro de animação para esta janela.
set_window_value(atk, num, AG_WINDOW_SFX, asset_get("sfx_swipe_weak2")); // Procura o recurso de som com nome vazio e o associa à janela; sem um nome válido, não há som identificado aqui.
set_window_value(atk, num, AG_WINDOW_HAS_SFX, 1); // Marca que a janela deve usar um efeito sonoro.
set_window_value(atk, num, AG_WINDOW_SFX_FRAME, 0); // Define o quadro 0 da animação como o momento de tocar o som.

// Active: fase em que as hitboxes configuradas mais abaixo podem acertar.
num++; // Avança o índice de 1 para 2 para configurar a segunda janela do ataque.
set_window_value(atk, num, AG_WINDOW_LENGTH, 4); // Faz a janela 2 durar 1 frame do jogo.
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1); // Configura 1 quadro de animação para esta janela.
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 1); // Inicia a animação desta janela no quadro 1.

// End: fase final do golpe, depois da janela ativa.
num++; // Avança o índice de 2 para 3 para configurar a terceira janela do ataque.
set_window_value(atk, num, AG_WINDOW_LENGTH, 1 ); // Faz a janela 3 durar 1 frame do jogo.
set_window_value(atk, num, AG_WINDOW_ANIM_FRAMES, 1); // Configura 1 quadro de animação para esta janela.
set_window_value(atk, num, AG_WINDOW_ANIM_FRAME_START, 2); // Inicia a animação desta janela no quadro 2.
set_window_value(atk, num, AG_WINDOW_HAS_WHIFFLAG, 1); // Ativa a penalidade de recuperação quando o golpe não acerta ninguém.

set_attack_value(atk, AG_NUM_WINDOWS, num); // Informa ao ataque que ele possui 3 janelas, pois num está no índice da última janela.

for(var i = 1; i<=5; i++){
    var dev = (i-1) % 2;
    var hy = -35 + (dev * -20);
    var hx = 30 - 15*(i-1);
    set_hitbox_value(atk, i, HG_HITBOX_TYPE, 1); // Define o tipo 1 de hitbox, conforme a classificação usada pelo jogo.
    set_hitbox_value(atk, i, HG_HITBOX_GROUP, 0); // Coloca esta hitbox no grupo 0, usado pelo jogo para agrupar/relacionar hitboxes.
    set_hitbox_value(atk, i, HG_WINDOW, 2); // Vincula a hitbox à janela 2, que é a fase ativa.
    set_hitbox_value(atk, i, HG_LIFETIME, 2); // Define a duração desta hitbox em 3 frames, dentro da janela associada.
    set_hitbox_value(atk, i, HG_HITBOX_X, hx); // Define o deslocamento horizontal da hitbox como 48 unidades em relação ao personagem.
    set_hitbox_value(atk, i, HG_HITBOX_Y, i == 3 ? -75 : hy); // Define o deslocamento vertical da hitbox como -28 unidades em relação ao personagem.
    set_hitbox_value(atk, i, HG_WIDTH, 30); // Define a largura da hitbox como 56 unidades.
    set_hitbox_value(atk, i, HG_HEIGHT, 30); // Define a altura da hitbox como 50 unidades.
    set_hitbox_value(atk, i, HG_PRIORITY, 5); // Define a prioridade 5 para resolver interações com outras hitboxes.
    set_hitbox_value(atk, i, HG_DAMAGE, 6); // Configura esta hitbox para causar 4 pontos de dano.
    set_hitbox_value(atk, i, HG_ANGLE, i == 3 ? 90 : (i > 3 ? 75 : 105) ); // Usa o ângulo especial 361, cujo resultado é interpretado pelo jogo segundo suas regras de lançamento.
    set_hitbox_value(atk, i, HG_ANGLE_FLIPPER, (i == 3 ? 0 : 7)); 
    set_hitbox_value(atk, i, HG_BASE_KNOCKBACK, 7); // Define 5 como valor base do impulso que lança o oponente.
    set_hitbox_value(atk, i, HG_KNOCKBACK_SCALING, .5); // Define 0,5 como fator de escala do impulso conforme as regras do jogo.
    set_hitbox_value(atk, i, HG_BASE_HITPAUSE, 3); // Define a pausa base de acerto em 6 frames.
    set_hitbox_value(atk, i, HG_HITPAUSE_SCALING, .4); // Define 0,5 como fator de escala da pausa de acerto.
    set_hitbox_value(atk, i, HG_HIT_SFX, asset_get("sfx_blow_medium2")); // Procura o recurso de som de acerto com nome vazio e o associa a esta hitbox.
}
set_num_hitboxes(atk, 5); // Registra 2 hitboxes no ataque, pois num contém o índice da última hitbox configurada.