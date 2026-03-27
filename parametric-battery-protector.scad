/* [Shown settings] */

// Thickness of bottom and side walls
wall_thickness = 2;

/* [Battery] */
battery_width = 34; // .1 
battery_height = 41; // .1
battery_length = 118; // .1

/* [Label] */
label = "TATTU";
label_size = 8; // .1
label_depth = 0.6; // .1
label_offset = 3; // .1

/* [Overall dimension] */
guard_height = 25; // .1
guard_length = 80; // .1

/* [Battery Strap Cutout] */
cutout_height = 12; // .1
cutout_width = 12; // .1
// Distance battery strap cutout is from the front
cutout_pushback = 35; // .1
cuttout_length = 22; // .1

/* [Smoothing] */
fillet = 1.5; // .1
chamfer_offset = 12; // .1
chamfer = "yes"; // [yes,no]

/* [Hidden] */
ySide = battery_width + wall_thickness * 2;
tolerance = 0.1;
battery = [battery_length, battery_width, battery_height];

difference() {
  $fn=50;
  translate([fillet,fillet,fillet])
    minkowski()
    {
      cube([guard_length-fillet*2, ySide-fillet*2, guard_height-fillet*2]);
      sphere(r=fillet );
    }   

  translate([wall_thickness, wall_thickness, wall_thickness]) 
    cube(battery);
  
  translate([cutout_pushback, -tolerance, -tolerance]) 
    cube([cuttout_length, cutout_width + tolerance, cutout_height + tolerance]);

  translate([cutout_pushback, ySide - cutout_width + tolerance, -tolerance]) 
    cube([cuttout_length, cutout_width + tolerance, cutout_height + tolerance]);
    
  if (chamfer == "yes") {
    translate([guard_length, -tolerance, chamfer_offset]) 
    rotate([0,-45])
    cube([50,ySide + tolerance * 2,50]);
  }
  
  rotate([180,0,-90])
  translate([-ySide / 2, -label_offset, -label_depth + tolerance])
    linear_extrude(label_depth)
    text(text = label, size = label_size, halign = "center", valign = "top", font = "Liberation Sans");
}

