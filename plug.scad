$fn = $preview ? 15 : 200;

difference(){
  translate([0,0,15]) {
    cylinder(15  , d1=13, d2=9.25);
  }
  translate([0,0,15]) cylinder(16  , d=7);
}

#translate([0,0,2.5]) {
  cylinder(12.5, d1=10, d2=13);
}

difference(){
  cylinder(5, d=24);
  translate([0,0,3.5]) cylinder(3, d=22);
}

difference() {
  linear_extrude(2.5) {
    hull() {
      translate([35,0,0]) circle(d=18);         
        circle(d=18 );       
    }
  }
  translate([35,0,-.2]) cylinder(3, d=15 );
}
