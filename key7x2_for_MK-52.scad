//Original project created by Menanue and located on Github: https://github.com/blackjetrock

/*  Shamelessly hacked by John W. to create a single row of seven keys with the text for the first seven keys. Change ks1 & ks2 to get the text for the second group. 

    This is because JLCPCB has a ten key limit per order, and PCBWay wanted to charge 9x what JLCPCB was charging.
*/
    
// Set ks1=0, and ks2=1 to emboss the tops of the keys to: 
// "STO", "R/W", "RTN", "GTO", "ADR", "R/S", "GSB"

// Set ks1=1, and ks2=0 to emboss the tops of the keys to: 
// "CHS", "EEX", "X<>Y", "ENT", "SST", "RCL", "BST"

// Changed the text to use "Bitstream Vera Sans:style=Bold" which allows
// much finer positioning of the text as well as slightly larger text. 
// The larger text makes it a bit easier to print with a 3D printer.

ks1 = 1; //Change this to a "0" and ks2 to a "1" to get the 2nd set of keys.
ks2 = 0;

td = 1.0;
tx = 8.5;
ty = 5.7;

module rounded_cube(td, tx, ty, tz)
{
cube([tx-td, ty, tz], center=true);
cube([tx, ty-td, tz], center=true);

translate([tx/2-td/2, ty/2-td/2, 0])
cylinder(d=td, h=tz, $fn=100, center=true);

translate([tx/2-td/2, -ty/2+td/2, 0])
cylinder(d=td, h=tz, $fn=100, center=true);

translate([-tx/2+td/2, ty/2-td/2, 0])
cylinder(d=td, h=tz, $fn=100, center=true);

translate([-tx/2+td/2, -ty/2+td/2, 0])
cylinder(d=td, h=tz, $fn=100, center=true);
}

tz = 4.8;       //Key height
tz_f = 0.85;    //Skirt thickness (might need to be increased by you 3D printer service
                //default 0.5mm)
pin_h = 1.5;
sprue_z= 1.6;   //Sprue thickness.

module keya()
{
rounded_cube(1.0, 8.5, 5.7, tz);
translate([0,0,-tz/2+tz_f/2])
rounded_cube(1.0, 6.5, 5.7+2, tz_f);

translate([-5, 0, -tz/2+sprue_z/2])      //Create horizontal sprues
cube([3, 2, sprue_z], center=true);
}

th = 1.0;
module hollow_cube(h)
{
 
 difference()
 {
     cube([8.5, 5.7+2, h], center=true);
     cube([8.5-th, 5.7-th+2, h+0.3], center=true);
     
 }   
}


module cross(a)
{
    rotate([0,0,a])
    translate([0,0,-tz/2-pin_h/2-0.55])
    cube([10,1,0.5], center=true);
}


module key(string)
{
difference()
    {
        keya();
        
        translate([-4.0,-1, 5/2-0.8])
        scale([.18, .2, .5])     //The first two variables change the font size.

        translate([0,0,-tz/2-4.5/2+3.0])
        cylinder(d=2.7,h=4.5,$fn=100,center=true);
    }
}

union(){
difference(){

scx=1.2; //Sets horizontal key spacing.
scy=1.5; //Sets vertical spacing.
labi = 0;
labels1 = [ 
"", "", "", "", "", "", "", "", "", "", "", "", "", ""
];

labels2 = [ 
"", "", "", "", "", "", "", "", "", "", "", "", "", ""
];

echo("ks1=", ks1);

xm = 6;     //Make just one row of seven buttons
ym = 0;

echo("xm=", xm);
echo("ym=", ym);

for(x = [0 : tx*scx : tx*scx*xm])
{
for(y = [0 : ty*scy : ty*scy*ym])
{
  
if(ks1)
{
translate([x,y,0])
rotate([0, 0, 0])
key(labels1[(x/(tx*scx))+7*y/(ty*scy)]);
}

if( ks2 )
{    
translate([x,y,0])
rotate([0, 0, 0])
key(labels2[(x/(tx*scx))+7*y/(ty*scy)]);
}

labi = labi+1;
}
}

echo("X step:",tx*scx);
echo("Y step:",ty*scy);

if (ks1){   //First set of keys.

linear_extrude(height=3)translate([-3.1,-1,0])text("CHS", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);

linear_extrude(height=3)translate([7.2,-1,0])text("EEX", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);

linear_extrude(height=3)translate([16.6,-1,0])text("X<>Y", font="Bitstream Vera Sans:style=Bold",size=2, spacing=.85);

linear_extrude(height=3)translate([27.6,-1,0])text("ENT", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);

linear_extrude(height=3)translate([37.7,-1,0])text("SST", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);

linear_extrude(height=3)translate([48.2,-1,0])text("RCL", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);

linear_extrude(height=3)translate([58.2,-1,0])text("BST", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);

}

else{   //Second set of keys.

linear_extrude(height=3)translate([-3.1,-1,0])text("STO", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);

linear_extrude(height=3)translate([7.2,-1,0])text("R/W", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);

linear_extrude(height=3)translate([17.4,-1,0])text("RTN", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);

linear_extrude(height=3)translate([27.5,-1,0])text("GTO", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);

linear_extrude(height=3)translate([37.7,-1,0])text("ADR", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);

linear_extrude(height=3)translate([48.5,-1,0])text("R/S", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);

linear_extrude(height=3)translate([58.1,-1,0])text("GSB", font="Bitstream Vera Sans:style=Bold",size=2, spacing=1);
}

}

//Insert a cube for each key that creates the "bottom" of the text.

translate([0, 0, .5])
cube([8, 5, 1.5], center=true);

translate([10.1, 0, .5])
cube([8, 5, 1.5], center=true);

translate([20.3, 0, .5])
cube([8, 5, 1.5], center=true);

translate([30.5, 0, .5])
cube([8, 5, 1.5], center=true);

translate([40.7, 0, .5])
cube([8, 5, 1.5], center=true);

translate([50.9, 0, .5])
cube([8, 5, 1.5], center=true);

translate([61.1, 0, .5])
cube([8, 5, 1.5], center=true);

}
