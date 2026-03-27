// Diameter of standoffs
post_width = 5; // .1
// Distance between standoffs center to center
post_spacing = 20; // .1

width = 8; // .1
height = 4; // .1

/* [Capacitor] */
capacitor_width = 10; // .1
// gap from the bottom
capacitor_offset = 1; // .1

/* [Hidden] */
$fn = 50;
tolerance = 0.1;

difference(){
  linear_extrude(height) {
    hull() {
      translate([post_spacing,0,0]) circle(width/2);
      circle(width/2);
    }
  }
  
  translate([post_spacing,0,-tolerance]) cylinder(10 + tolerance, post_width/2, post_width/2);  
  translate([0,0,-tolerance]) cylinder(10 + tolerance, post_width/2, post_width/2);
  
  translate([post_spacing/2, 10, 0 ]) 
  rotate([90])
  translate([0, capacitor_width/2 + capacitor_offset, 0 ]) 
    cylinder(20, capacitor_width/2, capacitor_width/2);
}