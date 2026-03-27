lens_diam = 13;
shroud_thickness = 1.6;
max_shroud_length = 20;

focal_length = 1.8; // .01
setback = 1;
fov_v = 92; // .1
fov_h = 127; // .1
fov_d = 60; // .1

/* [hidden] */
proj_dist = max_shroud_length * 1.5;
fn = 10;
$fn = fn * 10;
lens_r = lens_diam/2;
shroud_r = lens_r + shroud_thickness;

mink = 0;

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

module profile(m=0) {
  difference() {
    difference() {
      rotate([0, 90])
        cylinder(max_shroud_length, shroud_r-m/2, shroud_r-m/2);
      rotate([0, 90])
        translate([0,0,-1])
        cylinder(max_shroud_length + 1*2, lens_r+m/2, lens_r+m/2);
    }

    viewport();
  }
}
/*intersection() {
linear_extrude(shroud_r * 2, center = true) projection() profile();
rotate([-90,0,0]) linear_extrude(shroud_r * 2, center = true) projection() rotate([90,0,0]) profile();
}*/
//profile(0);
//scale([1, 1.1, 1.1]) profile();

//difference() {

  minkowski() {
    profile(mink);
    //rotate([45,0]) cube([0.1,1,1],center = true);
    if (mink > 0) {
      sphere(d=mink, $fn=fn*2);
    }
  }
  /*rotate([0, 90])
    translate([0,0,-1])
    cylinder(max_shroud_length + 1*2, lens_r, lens_r);*/

//}