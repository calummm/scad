lens_diam = 13;
lens_outer_diam = 15;
max_shroud_length = 20;

focal_length = 1.8; // .01
setback = 1;
fov_v = 92; // .1
fov_h = 127; // .1
fov_d = 60; // .1

/* [hidden] */
proj_dist = max_shroud_length * 1.5;
$fn = 50;
lens_r = lens_diam/2;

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

module profile() {
  difference() {
    difference() {
      rotate([0, 90])
        cylinder(max_shroud_length, lens_r+0.1, lens_r+0.1);
      rotate([0, 90])
        translate([0,0,-1])
        cylinder(max_shroud_length + 1*2, lens_r, lens_r);
    }

    viewport();
  }
}

// %linear_extrude(20, center = true) projection() profile();

profile();
//scale([1, 1.1, 1.1]) profile();

render() 
  minkowski() {
    profile();
    sphere([0.1,1,1],center = true);
  }

