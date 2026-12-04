//
// idcrook@users.noreply.github.com
// 2026-Dec-03
// via google AI mode

$fn = 64;

// Dimensions tailored to your 1000VA/600W front panel
//btn_od = 10.0;        // Your measured button outer diameter
btn_od = 12.5;        // bump because measurement was suspect
clearance = 0.6;      // Extra room so the button doesn't bind
inner_d = btn_od + clearance;
wall = 2.0;           // 2mm wall keeps outer width at 17.1mm (clear of LEDs)
height = 5.6;         // Tall enough to block accidental bumps/feet

difference() {
    // Outer ring
    cylinder(h = height, d = inner_d + (wall * 2));

    // Inner cutout for the 10mm button
    translate([0, 0, -0.5])
        cylinder(h = height + 1, d = inner_d);

    // Slight front chamfer for comfortable deliberate presses
    translate([0, 0, height - 1.0])
        cylinder(h = 1.2, d1 = inner_d, d2 = inner_d + 2.5);
}
