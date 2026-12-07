//hitbox_update

if (attack == AT_UAIR && hbox_num == 1) {
    if (hitbox_timer % 5 == 0) {
        for (var i = 1; i <= 4; i++) {
            can_hit[i] = true;
        }
    }
}

