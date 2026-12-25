// Presentation scenes only. Print the geometry in ../keyring.scad.
use <../keyring.scad>
use <palm.scad>
$fn = 64;
view = "views"; // [views,hand,angle,back]
angle = [-31, -26, 14];
ink = "#172838";
grey = "#516473";
rule = "#CAD1D3";
accent = "#D04715";

module creature(turn=[0,0,0]) {
    rotate(turn) translate([0,-19.625,-3.4]) {
        body();
        eyes();
    }
}

// A separate drawing plane for annotations and projected shadows.
// Its slope evens out OpenSCAD's lighting in the orthographic view.
module paper(c, z=0) {
    multmatrix([[1,0,0,0],[0,1,0,0],[0.5,0,1,z-65],[0,0,0,1]])
        color(c) linear_extrude(.045) children();
}

module label(x,y,s,h,align="left",c=ink,bold=false,gap=1) {
    paper(c,4) translate([x,y]) text(s,size=h,halign=align,valign="center",
        font=bold ? "Liberation Sans:style=Bold" : "Liberation Sans",spacing=gap,$fn=24);
}

module line(x1,y1,x2,y2,w=.11,c=rule) {
    paper(c,3) translate([x1,y1]) rotate(atan2(y2-y1,x2-x1))
        translate([0,-w/2]) square([norm([x2-x1,y2-y1]),w]);
}

module object_at(x,y,turn=[0,0,0],zoom=1,soft=1.5) {
    translate([x,y,0]) {
        scale(zoom) creature(turn);
        for (j=[1:12]) let(t=j/12)
            paper([.81+.19*sqrt(t),.826+.174*sqrt(t),.84+.16*sqrt(t)],-j*.12)
                translate([.36*soft,-.75*soft])
                    offset(r=t*soft,$fn=16) projection() scale(zoom) creature(turn);
    }
}

module views() {
    // 160 x 90 drawing frame
    label(-74,38.3,"Pixel creature",4.2,"left",ink,true);
    label(74,38,"45 × 39.25 × 6.8 mm",2.4,"right",grey);
    line(-74,32.8,74,32.8);
    line(-1,29,-1,-39);
    object_at(-37.5,-1.0,angle,1.42,2.3);
    label(-37.5,-37.5,"Angled view",2.1,"center",ink,true);
    object_at(19.8,12.5,[0,0,0],.702,1.3);
    object_at(56.8,12.5,[0,180,0],.702,1.3);
    label(19.8,-5.45,"Front",2.05,"center",ink,true);
    label(56.8,-5.45,"Back",2.05,"center",ink,true);
    line(4.5,-10.3,74,-10.3);
    translate([38.6,-23.5,0]) scale(1.21) creature([-90,0,0]);
    label(38.6,-14.8,"0.8 mm raised eyes",1.84,"center",ink,true);
    for (x=[38.6-8.9*1.21,38.6+8.9*1.21]) line(x,-16.8,x,-18.8,.115,grey);
    line(8.5,-27.6,8.5,-20.35,.11,grey);
    for (y=[-27.6,-20.35]) line(7.6,y,9.4,y,.11,grey);
    line(8.5,-27.6,8.5,-32.4,.11,grey);
    label(8.5,-35.2,"6 mm body",1.9,"left",ink,true);
    line(65.25,-28.0,65.25,-32.4,.11,grey);
    label(65.25,-35.2,"0.6 mm stepped chamfer",1.9,"right",ink,true);
}

module hand() {
    // Orthographic drawing with no relative magnification.
    translate([37,-19,0]) {
        paper("#CDA486",-3) offset(r=.55) palm_shape();
        paper("#FADEC5",-2.8) palm_shape();
        paper("#D39C74",-2.6) palm_lines();
        translate([-2,2,0]) {
            for (j=[1:12]) let(t=j/12)
                paper([.75+.23*sqrt(t),.5+.37*sqrt(t),.35+.42*sqrt(t)],-j*.12)
                    translate([1,-2.1]) offset(r=2*t,$fn=16) projection() creature();
            creature();
        }
    }
    label(-104,65,"In the hand",8,"left",ink,true);
    label(-104,49,"45 mm wide",5.3,"left",accent,true);
    label(-104,35,"39.25 mm tall",4.3,"left",grey);
    line(-104,-29,-47,-29,.34);
    label(-104,-39,"Scale illustration",3.9,"left",ink,true);
    label(-104,-49,"85 mm palm width",3.7,"left",grey);
}

if (view=="views") views();
else if (view=="hand") hand();
else if (view=="angle") object_at(0,1.5,[21,-35,-16],1,1.75);
else if (view=="back") object_at(0,0,[0,180,0]);
else assert(false,"Unknown presentation view");
