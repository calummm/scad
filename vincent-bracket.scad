include <Chamfers-for-OpenSCAD/Chamfer.scad>;

width = 20; // .1
thickness = 2; // .1
lowerLength = 40; // .1
upperLength = 40; // .1
chamfer = 5;
angle = 160;

/* [Hidden] */
$fn = 50;
tolerance = 0.1;



union () {
  intersection(){
    linear_extrude(width) {
      hull() {
        translate([lowerLength,0,0]) circle(d=thickness);
        circle(d=thickness);
      }
    }
    translate([-thickness/2, -thickness/2]) chamferCube([lowerLength+thickness, thickness, width], [[0, 0, 0, 0], [0, 0, 1, 1], [0, 0, 0, 0]], chamfer);
  }

  rotate([0, 0, angle]) {
    intersection(){
      linear_extrude(width) {
        hull() {
          translate([upperLength,0,0]) circle(d=thickness);
          circle(d=thickness);
        }
      } 
      translate([-thickness/2, -thickness/2]) chamferCube([upperLength+thickness, thickness, width], [[0, 0, 0, 0], [0, 0, 1, 1], [0, 0, 0, 0]], chamfer);
    }
  }
}
