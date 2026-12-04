// death is a script that is called when your character reaches a blastzone and is knocked out.
expies_scrap = 0;
expies_adrenaline_timer = 0;
expies_own_acid_timer = 0;
expies_critical_triggered = false;

if (instance_exists(expies_trap_id)) instance_destroy(expies_trap_id);
expies_trap_id = noone;

with (obj_article1) {
	if ("expies_scrap_owner" in self && expies_scrap_owner == other.id) instance_destroy();
}

with (obj_article2) {
	if ("expies_owner" in self && expies_owner == other.id) instance_destroy();
}

with (asset_get("oPlayer")) {
	if ("expies_acid_owner" in self && expies_acid_owner == other.id) {
		expies_acid_timer = 0;
		expies_acid_owner = noone;
	}
}