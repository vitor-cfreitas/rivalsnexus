if (countering) {
        take_damage(player, -1, -enemy_hitboxID.damage);
        take_damage(hit_player, player, enemy_hitboxID.damage);

        var attacker_x = get_instance_x(enemy_hitboxID.player_id);
        var attacker_y = get_instance_y(enemy_hitboxID.player_id);
        spawn_hit_fx(attacker_x, attacker_y, 157);
        var hitbox_x = (attacker_x - x) * spr_dir;
        var hitbox_y = attacker_y - y;

        // Cancel hitstun and knockback
        orig_knock = 0;
        hitstun = 0;
        hsp = 0;
        vsp = 0;
        old_hsp = 0;
        old_vsp = 0;
        
        // Flag success and jump to the counterattack window
        counter_triggered = true;
        set_state(free ? PS_ATTACK_AIR : PS_ATTACK_GROUND);
        window = 4;
        window_timer = 0;
        set_hitbox_value(AT_DSPECIAL, 1, HG_HITBOX_X, hitbox_x);
        set_hitbox_value(AT_DSPECIAL, 1, HG_HITBOX_Y, hitbox_y);
        create_hitbox(AT_DSPECIAL, 1, 0, 0);
}
