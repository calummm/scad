lens_diam = 13;

shroud_thickness = .1; // .1
max_shroud_length = 20; // .1

focal_length = 1.8; // .01
setback = 4;
fov_v = 75; // .1
fov_h = 125; // .1
fov_d = 150; // .1

/* [hidden] */
lens_outer_diam = lens_diam + shroud_thickness;
proj_dist = max_shroud_length * 1.5;

module degToTriangle(angle, distance) {
  y = distance * sin(angle / 2) / sin(90 - (angle / 2));
  
  polygon(points=[[0,0],[distance,y],[distance,-y]]);
}

module viewport() {
  translate([-focal_length - setback,0])
    intersection() {
      // vertical
      rotate([90,0])
        linear_extrude(proj_dist * 5, center = true)
        degToTriangle(fov_v, proj_dist);
      
      // horizontal
      linear_extrude(proj_dist * 5, center = true)
        degToTriangle(fov_h, proj_dist);
    }
}

module shroud() {
  difference() {
    difference() {
      rotate([0, 90])
        cylinder(max_shroud_length, lens_outer_diam, lens_outer_diam);
      rotate([0, 90])
        translate([0,0,-1])
          cylinder(max_shroud_length + 1*2, lens_diam, lens_diam);
     }

    viewport();
  }
}
$fn = 50;
minkowski() {
shroud();
sphere(center=true);
}

/*difference() {
  hull () {
    scale([1, 1.1, 1.1]) shroud();
  }
  scale([1.2,1]) hull () { shroud(); }
  viewport();
}*/
