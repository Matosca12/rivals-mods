if (!instance_exists(expies_scrap_owner)) {
	instance_destroy();
	exit;
}

expies_scrap_lifetime--;
expies_scrap_phase += 0.12;
image_index = (image_index + 0.15) mod 4;
y = expies_scrap_base_y + sin(expies_scrap_phase) * 2;

if (point_distance(x, y, expies_scrap_owner.x, expies_scrap_owner.y - 18) < 20
&& expies_scrap_owner.expies_scrap < 3) {
	expies_scrap_owner.expies_scrap = min(3, expies_scrap_owner.expies_scrap + 1);
	instance_destroy();
	exit;
}

if (expies_scrap_lifetime <= 0) instance_destroy();