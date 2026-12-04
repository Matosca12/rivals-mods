// hitbox_init is a script that is called when one of the character’s hitboxes is created. Always from the prespective of the hitbox.
if (attack == AT_NSPECIAL && player_id.expies_nspecial_level == 1) {
	expies_applies_acid = true;
}

if (attack == AT_DSPECIAL && player_id.expies_active_trap_level == 1) {
	expies_trap_level = 1;
}