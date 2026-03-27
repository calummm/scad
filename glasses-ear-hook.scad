armHeight = 4.0;
armThickness = 2.5;

layerHeight = 0.2;
sidewalls = 3;

topHeight = 1.5;
bottomHeight = 0.5;

height = 30.0;
length = 15.0;

legLength = 3.5;

curve = 1.5;
offUp = 4;

/* [Hidden] */
sideThickness = layerHeight * sidewalls;

$fn = $preview ? 20 : 200;

#translate([0, height-armHeight-topHeight, sideThickness]) square([20, armHeight]);

intersection(){
  difference(){
    square([length, height]);

    translate([0, offUp]) resize([length*2-legLength,(height-topHeight-armHeight-offUp-bottomHeight)*2])circle(1);
    
    //resize([length*2-legLength,(height-topHeight-armHeight)*2-offUp])circle(1);
  }

  resize([length*2,(height)*2*curve])circle(1);
}
/*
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
*/