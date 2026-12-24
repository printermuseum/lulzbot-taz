// This is the OpenSCAD font created with OpenSCAD-Font-Importer
include <Outage.scad>

TOPTEXTLEFT=21;
TOPTEXTBOTTOM=20;
TOPTEXTABOVE=5.0;
TOPTEXTSCALE=0.32;
TOPTEXTCOLOR="green";

BOTTEXTLEFT=49;
BOTTEXTBOTTOM=5;
BOTTEXTABOVE=5.0;
BOTTEXTSCALE=0.25;
BOTTEXTCOLOR="blue";

module nameplate() {
	color("black") import("NamePlateBlankMesh.stl", convexity=5);
}

module texttop() {
	translate(v=[TOPTEXTLEFT,TOPTEXTBOTTOM,TOPTEXTABOVE]) rotate(a=[0,180,0]) scale(v=[TOPTEXTSCALE,TOPTEXTSCALE,TOPTEXTSCALE]) union() {

	color(TOPTEXTCOLOR) translate([0,0,0]) rotate([0,180,0]) Outage("L");
	color(TOPTEXTCOLOR) translate([-39,0,0]) rotate([0,180,0]) Outage("U");
	color(TOPTEXTCOLOR) translate([-79,0,0]) rotate([0,180,0]) Outage("L");
	color(TOPTEXTCOLOR) translate([-116,0,0]) rotate([0,180,0]) Outage("Z");
	color(TOPTEXTCOLOR) translate([-158,0,0]) rotate([0,180,0]) Outage("B");
	color(TOPTEXTCOLOR) translate([-200,0,0]) rotate([0,180,0]) Outage("O");
	color(TOPTEXTCOLOR) translate([-241,0,0]) rotate([0,180,0]) Outage("T");
	}
}

module textbot() {
	color(TOPTEXTCOLOR) translate(v=[BOTTEXTLEFT,BOTTEXTBOTTOM,BOTTEXTABOVE]) rotate(a=[0,180,0]) scale(v=[BOTTEXTSCALE,BOTTEXTSCALE,BOTTEXTSCALE]) union() {

	color(BOTTEXTCOLOR) translate([0,0,0]) rotate([0,180,0]) Outage("T");
	color(BOTTEXTCOLOR) translate([-42,0,0]) rotate([0,180,0]) Outage("A");
	color(BOTTEXTCOLOR) translate([-86,0,0]) rotate([0,180,0]) Outage("Z");
	}
}

// Render what you want here
//difference(){
	nameplate();
	texttop();
	textbot();
//}

