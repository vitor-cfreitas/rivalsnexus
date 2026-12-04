// Desenha um contorno de depuração nas hitboxes enquanto sua janela ativa está em andamento.
if (state == PS_ATTACK_GROUND || state == PS_ATTACK_AIR) {
    // Os índices de hitbox começam em 1; get_num_hitboxes retorna quantas estão configuradas.
    for (var hitbox = 1; hitbox <= get_num_hitboxes(attack); hitbox++) {
        // Desenha apenas hitboxes vinculadas à janela que está ativa neste momento.
        if (get_hitbox_value(attack, hitbox, HG_WINDOW) == window) {
            // Lê posição e dimensões configuradas para esta hitbox.
            var hitbox_x = get_hitbox_value(attack, hitbox, HG_HITBOX_X);
            var hitbox_y = get_hitbox_value(attack, hitbox, HG_HITBOX_Y);
            var half_width = get_hitbox_value(attack, hitbox, HG_WIDTH) / 2;
            var half_height = get_hitbox_value(attack, hitbox, HG_HEIGHT) / 2;

            // Converte o deslocamento local em posição de tela e espelha o eixo X conforme a direção.
            var center_x = x + hitbox_x * spr_dir;
            var center_y = y + hitbox_y;

            // Desenha a área vermelha da hitbox.
            draw_rectangle_color(
                center_x - half_width,
                center_y - half_height,
                center_x + half_width,
                center_y + half_height,
                c_red, c_red,c_red, c_red,
                false
            );
        }
    }
}