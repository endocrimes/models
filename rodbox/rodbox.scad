color_bar_diameter = 35; // includes padding
color_bar_height = 75; // tall enough for cane pulls

wall_weight = 3;

for (x = [0:1:3]) {
    for (y = [0:1:1]) {
        translate([
            x * (wall_weight + color_bar_diameter),
            y * (wall_weight + color_bar_diameter), 0])
        rodbox(wall_weight, color_bar_diameter, color_bar_height);
    }
}

module rodbox(wall_weight, width, height) {
    union()
    translate([wall_weight+0.1, wall_weight+0.1, 0-wall_weight]) {
        cube([width-0.2, width-0.2, wall_weight]);
    }
    difference() {
        double_wall_weight = wall_weight * 2;
        padded_width = width+double_wall_weight;
        cube([padded_width, padded_width, height+wall_weight]);

        translate([wall_weight, wall_weight, wall_weight]) {
            cube([width, width, height]);
        }
    };
}
