// Kragg rock shards...
if (my_hitboxID.orig_player_id != self) exit;


if(nspecial_active){
	var victim_x = get_instance_x(hit_player_obj.player);
	var victim_y = get_instance_y(hit_player_obj.player) -30;
	take_damage(hit_player_obj.player, player, 0.5*my_hitboxID.damage);
    spawn_hit_fx(victim_x, victim_y, 21);
	sound_play(asset_get("sfx_absa_jab1"), false, -1, 1, 1);
}

switch my_hitboxID.attack{
	case AT_JAB:
	break;
}

/* custom hit fx auto layer
with hit_fx_obj if player_id == other && array_find_index([other., other.], hit_fx)+1 depth = other.depth+1;
//*/