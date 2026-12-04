// hit_player is a script that runs code when you hit an enemy player.
var hitmove = my_hitboxID.attack;
if (my_hitboxID.type == 1 && !expies_scrap_dropped && expies_scrap < 3
&& (hitmove == AT_JAB || hitmove == AT_DATTACK || hitmove == AT_FTILT
|| hitmove == AT_DTILT || hitmove == AT_UTILT || hitmove == AT_FSTRONG
|| hitmove == AT_USTRONG || hitmove == AT_DSTRONG)) {
	expies_scrap_dropped = true;
	var scrap_pickup = instance_create(hit_player_obj.x, hit_player_obj.y - 18, "obj_article1");
	scrap_pickup.expies_scrap_owner = id;
	scrap_pickup.player_id = id;
	scrap_pickup.hsp = -spr_dir * 1.5;
}

if ("expies_applies_acid" in my_hitboxID && my_hitboxID.expies_applies_acid) {
	hit_player_obj.expies_acid_timer = 180;
	hit_player_obj.expies_acid_owner = my_hitboxID.player_id;
}

if ("expies_trap_level" in my_hitboxID && my_hitboxID.expies_trap_level == 1) {
	hit_player_obj.expies_acid_timer = 180;
	hit_player_obj.expies_acid_owner = my_hitboxID.player_id;
}