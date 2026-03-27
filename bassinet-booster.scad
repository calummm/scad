legL = 30.5;
legH = 9.4;
legP = 4;
overallHeight = 40; //75
overallWidth = 30;
fillet = 3;

/* [Hidden] */
offsetW = legL + legP;
offsetY = overallHeight - offsetW/2 - (legH + legP)/2;

$fn = $preview ? 20 : 200;

module filletS () {
  translate([(legL+1)/2, -(legH+1)/2,0]) {
    difference(){
      translate([0, -fillet,0]) square(fillet);
      circle(d= fillet);
    }
  }
}

linear_extrude(overallWidth) {
  difference(){
    union() {
      square([legL + legP, legH + legP], center = true);
      translate([-offsetW/2, 0, 0]) square([legL + legP, offsetY ]);
    }
    square([legL, legH], center = true);  
    union(){
      filletS();
      mirror([1,0,0]){
        filletS();
      }
    }
  }

  translate([0, offsetY, 0]) {
  difference(){
    circle(d = offsetW);
    translate([0,-offsetW/4]) square([offsetW, offsetW/2], center = true);
  }
  }
}
