depth = 100;
width = 110;
height = 25;
lip = 2;
overhang = 5;
antiDrip = 0.75;
antiDripOffset = 1;
footSize = 11;

tapWidth = 46;
tapFromFront = 53;

tapBaseWidth = 58;
tapBaseHeight = 10;

tapInset = 10;
diverterSize = 1.5;
diverterOffset= 2.5;
fillet=1.5;

mainAngle = sqrt((pow(depth+overhang,2)-pow(height-lip,2)));


// tap 46

$fn = $preview ? 20 : 200;

module Body () {
  difference(){
  linear_extrude(width) polygon(points=[[-overhang,0],[depth,0],[depth,height],[-overhang, lip]]);

  linear_extrude(width) translate([-overhang+antiDrip+antiDripOffset,0]) circle(antiDrip);
  }
}

module TapCutOut () {
  rotate([-90,180]) {
  cylinder(h=height,d=tapWidth);
  translate([0,tapWidth/2,height/2]) cube([tapWidth,tapWidth,height],center=true);

  translate([0,0,-footSize]) cylinder(h=tapBaseHeight,d=tapBaseWidth);
  translate([0,tapBaseWidth/2,-tapBaseHeight/2]) cube([tapBaseWidth,tapBaseWidth,tapBaseHeight],center=true);
  }
}

//translate([0,-footSize]) 
module Foot() {
  rotate([90,0]) linear_extrude(footSize, scale=0.25) square(footSize);
}

module diverter() {
  //translate([0,lip+diverterSize-0.25]) rotate([0,90,mainAngle-90]) rotate([0,0,45]) translate([0,0,depth/2]) 
  
  
  translate([-overhang,lip,0]) rotate([0,90,mainAngle-90]) rotate([0,0,45]) translate([-diverterSize/2,-diverterSize/2]) cube([diverterSize,diverterSize,depth*2],center=false);
}

module EndFillet(){
  translate([-overhang,lip-fillet]) rotate([0,0,45]) cube([5,5,width]);
}

difference(){
  Body();

  translate([tapFromFront,0,width-tapInset]) TapCutOut();
  
  translate([0,0,width-diverterOffset])diverter();
  translate([0,0,diverterOffset])diverter();
  
  EndFillet();
}


Foot();
translate([depth,0]) mirror([1,0]) Foot();
translate([0,0,width]) mirror([0,0,1]) Foot();
translate([depth,0,width]) mirror([1,0,1]) Foot();