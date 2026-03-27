armHeight = 4.0;
armThickness = 2.5;

layerHeight = 0.2;
sidewalls = 3;

topHeight = 0.5;
bottomHeight = 0.25;

height = 30.0;
length = 15.0;

legLength = 3.5;

curve = 1.5;
offUp = 4;

shortener = 10;

/* [Hidden] */
sideThickness = layerHeight * sidewalls;

$fn = $preview ? 20 : 200;



difference(){

  // Main Body
  linear_extrude(sideThickness*2+armThickness){
    intersection(){
      difference(){
        square([length, height]);

        // Front curve
        #translate([0, offUp]) resize([length*2-legLength,(height-topHeight-armHeight-offUp-bottomHeight)*2])circle(1);
        
        // shortener
        translate([length-legLength,0]) difference(){
          square([legLength, shortener]);

          translate([(legLength/4)+1.26,shortener]) circle(legLength/3.5);
        }
        
      }
      // Back curve
      resize([length*2,(height)*2*curve])circle(1);
    }
  }

  // Arm
 translate([-1,0,sideThickness]) {
    linear_extrude(armThickness){
      translate([0, height-armHeight-topHeight]) rotate([0,0,-3]) square([20, armHeight]);
    }
  }
}
