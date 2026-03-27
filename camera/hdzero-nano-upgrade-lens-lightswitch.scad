lens_diam = 13;
shroud_thickness = 1.7;
max_shroud_length = 20;

focal_length = 1.8; // .01
setback = 1;
fov_v = 92; // .1
fov_h = 127; // .1
fov_d = 60; // .1

camera_angle = 50;

/* [hidden] */
proj_dist = max_shroud_length * 1.5;
fn = 10;
$fn = fn * 5;
lens_r = lens_diam/2;
shroud_r = lens_r + shroud_thickness;

mink = 1.5;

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
module guard() {
  minkowski() {
    profile(mink);
    //rotate([45,0]) cube([0.1,1,1],center = true);
    if (mink > 0) {
      difference() {
        sphere(d=mink, $fn=fn*2);
        translate([-0.5,0]) cube([1,1,1], center = true);
      }
    }
  }
  /*rotate([0, 90])
    translate([0,0,-1])
    cylinder(max_shroud_length + 1*2, lens_r, lens_r);*/

//}
}

module gapper() {
rotate([0, -90, 0])
difference() {
  cylinder(3, shroud_r, shroud_r);
  translate([0,0,2]) cylinder(5, lens_r, lens_r, center = true);
  }
}

translate([0, 0, -5.05]) rotate([90-camera_angle, 0, 0]) translate([0, 0, 9.2-mink/2]) {
  //cylinder(h = 5, r = shroud_r+1);
  rotate([0,-90,90]) {
    guard();
    gapper();    
  }
}


translate([0,-6.0,2.1]) rotate([-50, 0, 0]) rotate([0, 0, -90]) {
 // #gapper();
  //guard();
}
//translate([0,-5.9,2.1]) rotate([-50, 0, 0]) rotate([0, 0, -90]) guard();
render(convexity =2) {
  difference(){
    import("50_HDzero90_glassLens.stl");
    translate([0,13,-22]) rotate([45]) cube([40,10,10], center = true);
    translate([0, 0, -5]) rotate([90-camera_angle, 0, 0]) translate([0, 0, 9.2]) {
      cylinder(h = 5, r = shroud_r+1);
    }
    translate([0,14.25,-8]) cube([40,5,20], center = true);
  }
}
