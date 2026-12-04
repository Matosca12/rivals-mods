// attack_update is a script called when you're doing an attack. It runs for every in-game frame.
//B - Reversals
if (attack == AT_NSPECIAL || attack == AT_FSPECIAL || attack == AT_DSPECIAL || attack == AT_USPECIAL){
    trigger_b_reverse();
}

if (attack == AT_DSPECIAL && window == 1 && window_timer == 1 && !expies_trap_placed) {
	expies_trap_placed = true;
	if (instance_exists(expies_trap_id)) instance_destroy(expies_trap_id);

	var trap_level = 0;
	if (expies_scrap >= 3) {
		expies_scrap -= 3;
		trap_level = 3;
	} else if (expies_scrap > 0) {
		expies_scrap--;
		trap_level = 1;
	}

	expies_trap_id = instance_create(x + 24 * spr_dir, y - 2, "obj_article2");
	expies_trap_id.expies_owner = id;
	expies_trap_id.expies_trap_level = trap_level;
	expies_trap_id.sprite_index = sprite_get(trap_level == 3 ? "trap_electric" : trap_level == 1 ? "trap_acid" : "trap_bear");
	expies_trap_id.spr_dir = spr_dir;
}