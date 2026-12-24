include <font_base.scad>

module Outage_contour00x21_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[16, 1], [16, 0], [15, 0], 
		[10.5, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 5.5], [5, 10], 
		[5, 11], [6, 11], [10.5, 11.0], 
		[15, 11], [16, 11], [16, 10], 
		[16.0, 5.5], ]);
}

module Outage_contour00x21_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour00x21_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 10], [5, 11], [6, 11],steps,10);
	BezConic([15, 11], [16, 11], [16, 10],steps,10);
}
}

module Outage_contour00x21(steps=2) {
	difference() {
		union() {
			Outage_contour00x21_skeleton();
			Outage_contour00x21_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x21_subtractive_curves(steps);
	}
}

module Outage_contour10x21_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[15, 16], [15, 15], [14.5, 14.5], 
		[14, 14], [14, 14], [10.5, 14.0], 
		[7, 14], [7, 14], [6.5, 14.5], 
		[6, 15], [6, 16], [5.5, 30.0], 
		[5, 44], [5, 44], [5.5, 44.5], 
		[6, 45], [6, 45], [10.5, 45.0], 
		[15, 45], [16, 45], [16.0, 44.5], 
		[16, 44], [16, 44], [15.5, 30.0], 
		 ]);
}

module Outage_contour10x21_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([14.5, 14.5], [14, 14], [14, 14],steps,10);
	BezConic([7, 14], [7, 14], [6.5, 14.5],steps,10);
	BezConic([5, 44], [5, 44], [5.5, 44.5],steps,10);
	BezConic([5.5, 44.5], [6, 45], [6, 45],steps,10);
	BezConic([16.0, 44.5], [16, 44], [16, 44],steps,10);
}
}

module Outage_contour10x21_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([15, 16], [15, 15], [14.5, 14.5],steps,10);
	BezConic([6.5, 14.5], [6, 15], [6, 16],steps,10);
	BezConic([15, 45], [16, 45], [16.0, 44.5],steps,10);
}
}

module Outage_contour10x21(steps=2) {
	difference() {
		union() {
			Outage_contour10x21_skeleton();
			Outage_contour10x21_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x21_additive_curves(steps);
	}
}

module Outage_chunk10x21(steps=2) {
	difference() {
		Outage_contour00x21(steps);
		scale([1,1,1.1]) Outage_contour10x21(steps);
	}
}

Outage_bbox0x21=[[5, 0], [16, 45]];

module Outage_letter0x21(detail=2) {
	Outage_chunk10x21(steps=detail);
} //end skeleton

module Outage_contour00x22_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[14, 33], [14, 33], [13.5, 32.5], 
		[13, 32], [13, 32], [10.0, 32.0], 
		[7, 32], [7, 32], [6.5, 32.5], 
		[6, 33], [6, 33], [5.5, 40.5], 
		[5, 48], [5, 49], [5.0, 49.0], 
		[5, 49], [6, 49], [10.0, 49.0], 
		[14, 49], [14, 49], [14.5, 49.0], 
		[15, 49], [15, 48], [14.5, 40.5], 
		 ]);
}

module Outage_contour00x22_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([13.5, 32.5], [13, 32], [13, 32],steps,10);
	BezConic([7, 32], [7, 32], [6.5, 32.5],steps,10);
	BezConic([6.5, 32.5], [6, 33], [6, 33],steps,10);
	BezConic([5, 48], [5, 49], [5.0, 49.0],steps,10);
	BezConic([5.0, 49.0], [5, 49], [6, 49],steps,10);
	BezConic([14, 49], [14, 49], [14.5, 49.0],steps,10);
}
}

module Outage_contour00x22_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([14, 33], [14, 33], [13.5, 32.5],steps,10);
	BezConic([14.5, 49.0], [15, 49], [15, 48],steps,10);
}
}

module Outage_contour00x22(steps=2) {
	difference() {
		union() {
			Outage_contour00x22_skeleton();
			Outage_contour00x22_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x22_additive_curves(steps);
	}
}

module Outage_contour10x22_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[26, 33], [26, 33], [25.5, 32.5], 
		[25, 32], [25, 32], [22.0, 32.0], 
		[19, 32], [19, 32], [18.5, 32.5], 
		[18, 33], [18, 33], [17.5, 40.5], 
		[17, 48], [17, 49], [18, 49], 
		[22.0, 49.0], [26, 49], [27, 49], 
		[27.0, 49.0], [27, 49], [27, 48], 
		[26.5, 40.5], ]);
}

module Outage_contour10x22_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([25.5, 32.5], [25, 32], [25, 32],steps,10);
	BezConic([19, 32], [19, 32], [18.5, 32.5],steps,10);
	BezConic([18.5, 32.5], [18, 33], [18, 33],steps,10);
	BezConic([26, 49], [27, 49], [27.0, 49.0],steps,10);
}
}

module Outage_contour10x22_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([26, 33], [26, 33], [25.5, 32.5],steps,10);
	BezConic([17, 48], [17, 49], [18, 49],steps,10);
	BezConic([27.0, 49.0], [27, 49], [27, 48],steps,10);
}
}

module Outage_contour10x22(steps=2) {
	difference() {
		union() {
			Outage_contour10x22_skeleton();
			Outage_contour10x22_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x22_additive_curves(steps);
	}
}

module Outage_chunk00x22(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x22(steps);
	scale([1,1,1.1]) Outage_contour10x22(steps);
	}
}

Outage_bbox0x22=[[5, 32], [27, 49]];

module Outage_letter0x22(detail=2) {
	Outage_chunk00x22(steps=detail);
} //end skeleton

module Outage_contour00x23_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[21, 1], [21, 1], [20.5, 0.5], 
		[20, 0], [19, 0], [15.0, 0.0], 
		[11, 0], [10, 0], [10.0, 0.5], 
		[10, 1], [10, 1], [10.0, 4.0], 
		[10, 7], [7.0, 7.0], [4, 7], 
		[4, 7], [3.5, 7.0], [3, 7], 
		[3, 8], [3.5, 12.0], [4, 16], 
		[4, 17], [4.5, 17.0], [5, 17], 
		[6, 17], [9.0, 17.0], [12, 17], 
		[12.5, 22.0], [13, 27], [10.0, 27.0], 
		[7, 27], [6, 27], [6.0, 27.5], 
		[6, 28], [6, 28], [6.5, 32.0], 
		[7, 36], [7, 38], [8, 38], 
		[11.0, 38.0], [14, 38], [14.5, 41.0], 
		[15, 44], [15, 44], [15.5, 44.5], 
		[16, 45], [16, 45], [20.5, 45.0], 
		[25, 45], [25, 45], [25.5, 44.5], 
		[26, 44], [26, 44], [25.5, 41.0], 
		[25, 38], [24.5, 32.5], [24, 27], 
		[23.5, 25.0], [23, 23], [22.0, 13.5], 
		[21, 4],[21.0, 2.5], ]);
}

module Outage_contour00x23_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([10.0, 0.5], [10, 1], [10, 1],steps,10);
	BezConic([4, 7], [4, 7], [3.5, 7.0],steps,10);
	BezConic([4.5, 17.0], [5, 17], [6, 17],steps,10);
	BezConic([6.0, 27.5], [6, 28], [6, 28],steps,10);
	BezConic([15, 44], [15, 44], [15.5, 44.5],steps,10);
	BezConic([15.5, 44.5], [16, 45], [16, 45],steps,10);
	BezConic([25.5, 44.5], [26, 44], [26, 44],steps,10);
}
}

module Outage_contour00x23_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([21, 1], [21, 1], [20.5, 0.5],steps,10);
	BezConic([20.5, 0.5], [20, 0], [19, 0],steps,10);
	BezConic([11, 0], [10, 0], [10.0, 0.5],steps,10);
	BezConic([3.5, 7.0], [3, 7], [3, 8],steps,10);
	BezConic([4, 16], [4, 17], [4.5, 17.0],steps,10);
	BezConic([7, 27], [6, 27], [6.0, 27.5],steps,10);
	BezConic([7, 36], [7, 38], [8, 38],steps,10);
	BezConic([25, 45], [25, 45], [25.5, 44.5],steps,10);
}
}

module Outage_contour00x23(steps=2) {
	difference() {
		union() {
			Outage_contour00x23_skeleton();
			Outage_contour00x23_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x23_subtractive_curves(steps);
	}
}

module Outage_contour10x23_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[52, 38], [52, 38], [52.5, 37.5], 
		[53, 37], [53, 36], [52.5, 32.0], 
		[52, 28], [52, 28], [51.5, 27.5], 
		[51, 27], [50, 27], [47.0, 27.0], 
		[44, 27], [43.5, 22.0], [43, 17], 
		[46.0, 17.0], [49, 17], [50, 17], 
		[50.0, 17.0], [50, 17], [50, 16], 
		[49.5, 12.0], [49, 8], [49, 7], 
		[48.5, 7.0], [48, 7], [48, 7], 
		[45.0, 7.0], [42, 7], [41.5, 4.0], 
		[41, 1], [41, 1], [40.5, 0.5], 
		[40, 0], [40, 0], [35.5, 0.0], 
		[31, 0], [31, 0], [30.5, 0.5], 
		[30, 1], [30, 1], [30.5, 4.0], 
		[31, 7], [31.5, 12.5], [32, 18], 
		[32.5, 22.5], [33, 27], [33.5, 32.5], 
		[34, 38], [34.5, 41.0], [35, 44], 
		[35, 44], [35.5, 44.5], [36, 45], 
		[37, 45], [41.0, 45.0], [45, 45], 
		[46, 45], [46.0, 44.5], [46, 44], 
		[46, 44], [46.0, 41.0], [46, 38], 
		[49.0, 38.0], ]);
}

module Outage_contour10x23_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([49, 17], [50, 17], [50.0, 17.0],steps,10);
	BezConic([48.5, 7.0], [48, 7], [48, 7],steps,10);
	BezConic([40.5, 0.5], [40, 0], [40, 0],steps,10);
	BezConic([31, 0], [31, 0], [30.5, 0.5],steps,10);
	BezConic([30.5, 0.5], [30, 1], [30, 1],steps,10);
	BezConic([35, 44], [35, 44], [35.5, 44.5],steps,10);
	BezConic([46.0, 44.5], [46, 44], [46, 44],steps,10);
}
}

module Outage_contour10x23_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([52, 38], [52, 38], [52.5, 37.5],steps,10);
	BezConic([52.5, 37.5], [53, 37], [53, 36],steps,10);
	BezConic([52, 28], [52, 28], [51.5, 27.5],steps,10);
	BezConic([51.5, 27.5], [51, 27], [50, 27],steps,10);
	BezConic([50.0, 17.0], [50, 17], [50, 16],steps,10);
	BezConic([49, 8], [49, 7], [48.5, 7.0],steps,10);
	BezConic([41, 1], [41, 1], [40.5, 0.5],steps,10);
	BezConic([35.5, 44.5], [36, 45], [37, 45],steps,10);
	BezConic([45, 45], [46, 45], [46.0, 44.5],steps,10);
}
}

module Outage_contour10x23(steps=2) {
	difference() {
		union() {
			Outage_contour10x23_skeleton();
			Outage_contour10x23_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x23_additive_curves(steps);
	}
}

module Outage_chunk10x23(steps=2) {
	difference() {
		Outage_contour00x23(steps);
		scale([1,1,1.1]) Outage_contour10x23(steps);
	}
}

Outage_bbox0x23=[[3, 0], [53, 45]];

module Outage_letter0x23(detail=2) {
	Outage_chunk10x23(steps=detail);
} //end skeleton

module Outage_contour00x24_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[31, 27], [32, 27], [33.5, 26.5], 
		[35, 26], [36.0, 25.0], [37, 24], 
		[37.5, 22.5], [38, 21], [38, 20], 
		[38.0, 19.5], [38, 19], [38.0, 13.5], 
		[38, 8], [38.0, 7.5], [38, 7], 
		[38, 6], [37.5, 4.5], [37, 3], 
		[36.0, 2.0], [35, 1], [33.5, 0.5], 
		[32, 0], [31, 0], [28.0, 0.0], 
		[25, 0], [25.0, -1.5], [25, -3], 
		[25, -4], [24.5, -4.0], [24, -4], 
		[23, -4], [20.5, -4.0], [18, -4], 
		[18, -4], [17.5, -4.0], [17, -4], 
		[17, -3], [17.0, -1.5], [17, 0], 
		[11.0, 0.0], [5, 0], [4, 0], 
		[4, 1], [4.0, 5.0], [4, 9], 
		[4, 9], [4.0, 9.5], [4, 10], 
		[5, 10], [11.5, 10.0], [18, 10], 
		[18.0, 14.0], [18, 18], [17.0, 18.0], 
		[16, 18], [15.0, 18.0], [14, 18], 
		[12.5, 18.0], [11, 18], [10, 18], 
		[8.5, 18.5], [7, 19], [6.0, 20.0], 
		[5, 21], [4.5, 22.5], [4, 24], 
		[4, 25], [4.0, 25.5], [4, 26], 
		[4.0, 31.5], [4, 37], [4.0, 37.0], 
		[4, 37], [4, 39], [4.5, 40.5], 
		[5, 42], [6.0, 43.0], [7, 44], 
		[8.5, 44.5], [10, 45], [11, 45], 
		[14.0, 45.0], [17, 45], [17.0, 46.5], 
		[17, 48], [17, 48], [17.5, 48.5], 
		[18, 49], [18, 49], [20.5, 49.0], 
		[23, 49], [24, 49], [24.5, 48.5], 
		[25, 48], [25, 48], [25.0, 46.5], 
		[25, 45], [30.0, 45.0], [35, 45], 
		[36, 45], [36.5, 44.5], [37, 44], 
		[37, 44], [37.0, 40.0], [37, 36], 
		[37, 35], [36.5, 35.0], [36, 35], 
		[35, 35], [29.5, 35.0], [24, 35], 
		[24.0, 31.0], [24, 27], [24.5, 27.0], 
		[25, 27], [26.5, 27.0], [28, 27], 
		[29.5, 27.0], ]);
}

module Outage_contour00x24_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([24.5, -4.0], [24, -4], [23, -4],steps,10);
	BezConic([18, -4], [18, -4], [17.5, -4.0],steps,10);
	BezConic([4, 9], [4, 9], [4.0, 9.5],steps,10);
	BezConic([17, 48], [17, 48], [17.5, 48.5],steps,10);
	BezConic([17.5, 48.5], [18, 49], [18, 49],steps,10);
	BezConic([24.5, 48.5], [25, 48], [25, 48],steps,10);
	BezConic([36.5, 44.5], [37, 44], [37, 44],steps,10);
	BezConic([36.5, 35.0], [36, 35], [35, 35],steps,10);
}
}

module Outage_contour00x24_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([31, 27], [32, 27], [33.5, 26.5],steps,10);
	BezConic([33.5, 26.5], [35, 26], [36.0, 25.0],steps,10);
	BezConic([36.0, 25.0], [37, 24], [37.5, 22.5],steps,10);
	BezConic([37.5, 22.5], [38, 21], [38, 20],steps,10);
	BezConic([38, 7], [38, 6], [37.5, 4.5],steps,10);
	BezConic([37.5, 4.5], [37, 3], [36.0, 2.0],steps,10);
	BezConic([36.0, 2.0], [35, 1], [33.5, 0.5],steps,10);
	BezConic([33.5, 0.5], [32, 0], [31, 0],steps,10);
	BezConic([25, -3], [25, -4], [24.5, -4.0],steps,10);
	BezConic([17.5, -4.0], [17, -4], [17, -3],steps,10);
	BezConic([5, 0], [4, 0], [4, 1],steps,10);
	BezConic([4.0, 9.5], [4, 10], [5, 10],steps,10);
	BezConic([11, 18], [10, 18], [8.5, 18.5],steps,10);
	BezConic([8.5, 18.5], [7, 19], [6.0, 20.0],steps,10);
	BezConic([6.0, 20.0], [5, 21], [4.5, 22.5],steps,10);
	BezConic([4.5, 22.5], [4, 24], [4, 25],steps,10);
	BezConic([4, 37], [4, 39], [4.5, 40.5],steps,10);
	BezConic([4.5, 40.5], [5, 42], [6.0, 43.0],steps,10);
	BezConic([6.0, 43.0], [7, 44], [8.5, 44.5],steps,10);
	BezConic([8.5, 44.5], [10, 45], [11, 45],steps,10);
	BezConic([23, 49], [24, 49], [24.5, 48.5],steps,10);
	BezConic([35, 45], [36, 45], [36.5, 44.5],steps,10);
	BezConic([37, 36], [37, 35], [36.5, 35.0],steps,10);
}
}

module Outage_contour00x24(steps=2) {
	difference() {
		union() {
			Outage_contour00x24_skeleton();
			Outage_contour00x24_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x24_subtractive_curves(steps);
	}
}

module Outage_contour10x24_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[18, 27], [18.0, 31.0], [18, 35], 
		[16.5, 35.0], [15, 35], [14, 35], 
		[14.0, 34.5], [14, 34], [14, 33], 
		[14.0, 30.5], [14, 28], [14, 28], 
		[14.0, 27.5], [14, 27], [15, 27], 
		[16.5, 27.0], ]);
}

module Outage_contour10x24_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([15, 35], [14, 35], [14.0, 34.5],steps,10);
	BezConic([14.0, 34.5], [14, 34], [14, 33],steps,10);
	BezConic([14.0, 27.5], [14, 27], [15, 27],steps,10);
}
}

module Outage_contour10x24_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([14, 28], [14, 28], [14.0, 27.5],steps,10);
}
}

module Outage_contour10x24(steps=2) {
	difference() {
		union() {
			Outage_contour10x24_skeleton();
			Outage_contour10x24_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x24_additive_curves(steps);
	}
}

module Outage_contour20x24_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[28, 17], [28, 17], [27.5, 17.5], 
		[27, 18], [27, 18], [25.5, 18.0], 
		[24, 18], [24.0, 14.0], [24, 10], 
		[25.5, 10.0], [27, 10], [27, 10], 
		[27.5, 10.5], [28, 11], [28, 11], 
		[28.0, 14.0], ]);
}

module Outage_contour20x24_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([28, 17], [28, 17], [27.5, 17.5],steps,10);
	BezConic([27.5, 17.5], [27, 18], [27, 18],steps,10);
	BezConic([27, 10], [27, 10], [27.5, 10.5],steps,10);
	BezConic([27.5, 10.5], [28, 11], [28, 11],steps,10);
}
}

module Outage_contour20x24_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour20x24(steps=2) {
	difference() {
		union() {
			Outage_contour20x24_skeleton();
			Outage_contour20x24_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour20x24_additive_curves(steps);
	}
}

module Outage_chunk10x24(steps=2) {
	difference() {
		Outage_contour00x24(steps);
		scale([1,1,1.1]) Outage_contour10x24(steps);
	scale([1,1,1.1]) Outage_contour20x24(steps);
	}
}

Outage_bbox0x24=[[4, -4], [38, 49]];

module Outage_letter0x24(detail=2) {
	Outage_chunk10x24(steps=detail);
} //end skeleton

module Outage_contour00x25_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[8, 25], [6, 25], [5.0, 25.5], 
		[4, 26], [4, 28], [4.0, 34.5], 
		[4, 41], [4, 43], [5.0, 44.0], 
		[6, 45], [8, 45], [9.0, 45.0], 
		[10, 45], [11.0, 45.0], [12, 45], 
		[12.5, 45.0], [13, 45], [13.5, 45.0], 
		[14, 45], [15.0, 45.0], [16, 45], 
		[18, 45], [19.0, 44.0], [20, 43], 
		[20, 41], [20.0, 34.5], [20, 28], 
		[20, 26], [19.0, 25.5], [18, 25], 
		[16, 25], [15.0, 25.0], [14, 25], 
		[13.5, 25.0], [13, 25], [12.5, 25.0], 
		[12, 25], [11.0, 25.0], [10, 25], 
		[9.0, 25.0], ]);
}

module Outage_contour00x25_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour00x25_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([8, 25], [6, 25], [5.0, 25.5],steps,10);
	BezConic([5.0, 25.5], [4, 26], [4, 28],steps,10);
	BezConic([4, 41], [4, 43], [5.0, 44.0],steps,10);
	BezConic([5.0, 44.0], [6, 45], [8, 45],steps,10);
	BezConic([16, 45], [18, 45], [19.0, 44.0],steps,10);
	BezConic([19.0, 44.0], [20, 43], [20, 41],steps,10);
	BezConic([20, 28], [20, 26], [19.0, 25.5],steps,10);
	BezConic([19.0, 25.5], [18, 25], [16, 25],steps,10);
}
}

module Outage_contour00x25(steps=2) {
	difference() {
		union() {
			Outage_contour00x25_skeleton();
			Outage_contour00x25_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x25_subtractive_curves(steps);
	}
}

module Outage_contour10x25_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[10, 39], [10.0, 34.5], [10, 30], 
		[12.0, 30.0], [14, 30], [14.0, 34.5], 
		[14, 39],[12.0, 39.0], ]);
}

module Outage_contour10x25_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x25_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x25(steps=2) {
	difference() {
		union() {
			Outage_contour10x25_skeleton();
			Outage_contour10x25_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x25_additive_curves(steps);
	}
}

module Outage_contour20x25_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[43, 20], [44, 20], [45.0, 19.0], 
		[46, 18], [46, 17], [46.0, 10.0], 
		[46, 3], [46, 2], [45.0, 1.0], 
		[44, 0], [43, 0], [41.5, 0.0], 
		[40, 0], [39.5, 0.0], [39, 0], 
		[38.5, 0.0], [38, 0], [37.0, 0.0], 
		[36, 0], [35.0, 0.0], [34, 0], 
		[32, 0], [31.0, 1.0], [30, 2], 
		[30, 3], [30.0, 10.0], [30, 17], 
		[30, 18], [31.0, 19.0], [32, 20], 
		[34, 20], [35.0, 20.0], [36, 20], 
		[37.0, 20.0], [38, 20], [38.5, 20.0], 
		[39, 20], [39.5, 20.0], [40, 20], 
		[41.5, 20.0], ]);
}

module Outage_contour20x25_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour20x25_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([43, 20], [44, 20], [45.0, 19.0],steps,10);
	BezConic([45.0, 19.0], [46, 18], [46, 17],steps,10);
	BezConic([46, 3], [46, 2], [45.0, 1.0],steps,10);
	BezConic([45.0, 1.0], [44, 0], [43, 0],steps,10);
	BezConic([34, 0], [32, 0], [31.0, 1.0],steps,10);
	BezConic([31.0, 1.0], [30, 2], [30, 3],steps,10);
	BezConic([30, 17], [30, 18], [31.0, 19.0],steps,10);
	BezConic([31.0, 19.0], [32, 20], [34, 20],steps,10);
}
}

module Outage_contour20x25(steps=2) {
	difference() {
		union() {
			Outage_contour20x25_skeleton();
			Outage_contour20x25_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour20x25_subtractive_curves(steps);
	}
}

module Outage_contour30x25_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[41, 15], [38.5, 15.0], [36, 15], 
		[36.0, 10.0], [36, 5], [38.5, 5.0], 
		[41, 5],[41.0, 10.0], ]);
}

module Outage_contour30x25_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour30x25_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour30x25(steps=2) {
	difference() {
		union() {
			Outage_contour30x25_skeleton();
			Outage_contour30x25_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour30x25_additive_curves(steps);
	}
}

module Outage_contour40x25_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[42, 45], [43, 45], [43.0, 44.5], 
		[43, 44], [43, 44], [30.5, 22.5], 
		[18, 1], [18, 1], [17.5, 0.5], 
		[17, 0], [17, 0], [12.5, 0.0], 
		[8, 0], [7, 0], [7.0, 0.5], 
		[7, 1], [7, 1], [19.5, 22.5], 
		[32, 44], [32, 44], [32.5, 44.5], 
		[33, 45], [34, 45], [38.0, 45.0], 
		 ]);
}

module Outage_contour40x25_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([43.0, 44.5], [43, 44], [43, 44],steps,10);
	BezConic([17.5, 0.5], [17, 0], [17, 0],steps,10);
	BezConic([7.0, 0.5], [7, 1], [7, 1],steps,10);
	BezConic([32, 44], [32, 44], [32.5, 44.5],steps,10);
}
}

module Outage_contour40x25_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42, 45], [43, 45], [43.0, 44.5],steps,10);
	BezConic([18, 1], [18, 1], [17.5, 0.5],steps,10);
	BezConic([8, 0], [7, 0], [7.0, 0.5],steps,10);
	BezConic([32.5, 44.5], [33, 45], [34, 45],steps,10);
}
}

module Outage_contour40x25(steps=2) {
	difference() {
		union() {
			Outage_contour40x25_skeleton();
			Outage_contour40x25_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour40x25_subtractive_curves(steps);
	}
}

module Outage_chunk10x25(steps=2) {
	difference() {
		Outage_contour00x25(steps);
		scale([1,1,1.1]) Outage_contour10x25(steps);
	}
}

module Outage_chunk20x25(steps=2) {
	difference() {
		Outage_contour20x25(steps);
		scale([1,1,1.1]) Outage_contour30x25(steps);
	}
}

module Outage_chunk30x25(steps=2) {
	difference() {
		Outage_contour40x25(steps);
		
	}
}

Outage_bbox0x25=[[4, 0], [46, 45]];

module Outage_letter0x25(detail=2) {
	Outage_chunk10x25(steps=detail);
	Outage_chunk20x25(steps=detail);
	Outage_chunk30x25(steps=detail);
} //end skeleton

module Outage_contour00x26_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[41, 27], [42, 27], [42.0, 26.5], 
		[42, 26], [42, 26], [42.0, 22.5], 
		[42, 19], [42, 18], [42.0, 18.0], 
		[42, 18], [41, 18], [40.5, 18.0], 
		[40, 18], [40.0, 18.0], [40, 18], 
		[40, 18], [39.5, 17.5], [39, 17], 
		[39, 17], [39.0, 12.0], [39, 7], 
		[39, 6], [38.5, 4.5], [38, 3], 
		[37.0, 2.0], [36, 1], [34.5, 0.5], 
		[33, 0], [32, 0], [22.0, 0.0], 
		[12, 0], [11, 0], [9.5, 0.5], 
		[8, 1], [7.0, 2.0], [6, 3], 
		[5.5, 4.5], [5, 6], [5, 7], 
		[5.0, 11.0], [5, 15], [5.0, 15.5], 
		[5, 16], [5, 17], [5.0, 17.5], 
		[5, 18], [6, 18], [6.0, 18.5], 
		[6, 19], [6.5, 19.5], [7, 20], 
		[7.5, 20.5], [8, 21], [8, 21], 
		[8.5, 21.5], [9, 22], [9, 22], 
		[9, 23], [8.5, 23.5], [8, 24], 
		[8, 24], [7.0, 25.5], [6, 27], 
		[5, 27], [5.0, 27.5], [5, 28], 
		[5, 29], [5.0, 33.0], [5, 37], 
		[5, 39], [5.5, 40.5], [6, 42], 
		[7.0, 43.0], [8, 44], [9.5, 44.5], 
		[11, 45], [12, 45], [25.0, 45.0], 
		[38, 45], [38, 45], [38.5, 44.5], 
		[39, 44], [39, 44], [39.0, 40.0], 
		[39, 36], [39, 36], [38.5, 35.5], 
		[38, 35], [38, 35], [27.5, 35.0], 
		[17, 35], [16, 35], [15.5, 34.5], 
		[15, 34], [15, 34], [15.0, 31.0], 
		[15, 28], [15, 28], [15.5, 27.5], 
		[16, 27], [17, 27], [29.0, 27.0], 
		 ]);
}

module Outage_contour00x26_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42.0, 26.5], [42, 26], [42, 26],steps,10);
	BezConic([42, 19], [42, 18], [42.0, 18.0],steps,10);
	BezConic([42.0, 18.0], [42, 18], [41, 18],steps,10);
	BezConic([39.5, 17.5], [39, 17], [39, 17],steps,10);
	BezConic([5, 16], [5, 17], [5.0, 17.5],steps,10);
	BezConic([8, 21], [8, 21], [8.5, 21.5],steps,10);
	BezConic([8.5, 21.5], [9, 22], [9, 22],steps,10);
	BezConic([9, 22], [9, 23], [8.5, 23.5],steps,10);
	BezConic([8.5, 23.5], [8, 24], [8, 24],steps,10);
	BezConic([5.0, 27.5], [5, 28], [5, 29],steps,10);
	BezConic([38.5, 44.5], [39, 44], [39, 44],steps,10);
	BezConic([38.5, 35.5], [38, 35], [38, 35],steps,10);
	BezConic([17, 35], [16, 35], [15.5, 34.5],steps,10);
	BezConic([15.5, 34.5], [15, 34], [15, 34],steps,10);
	BezConic([15.5, 27.5], [16, 27], [17, 27],steps,10);
}
}

module Outage_contour00x26_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([41, 27], [42, 27], [42.0, 26.5],steps,10);
	BezConic([40, 18], [40, 18], [39.5, 17.5],steps,10);
	BezConic([39, 7], [39, 6], [38.5, 4.5],steps,10);
	BezConic([38.5, 4.5], [38, 3], [37.0, 2.0],steps,10);
	BezConic([37.0, 2.0], [36, 1], [34.5, 0.5],steps,10);
	BezConic([34.5, 0.5], [33, 0], [32, 0],steps,10);
	BezConic([12, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5.0, 17.5], [5, 18], [6, 18],steps,10);
	BezConic([6, 27], [5, 27], [5.0, 27.5],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [12, 45],steps,10);
	BezConic([38, 45], [38, 45], [38.5, 44.5],steps,10);
	BezConic([39, 36], [39, 36], [38.5, 35.5],steps,10);
	BezConic([15, 28], [15, 28], [15.5, 27.5],steps,10);
}
}

module Outage_contour00x26(steps=2) {
	difference() {
		union() {
			Outage_contour00x26_skeleton();
			Outage_contour00x26_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x26_subtractive_curves(steps);
	}
}

module Outage_contour10x26_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[29, 19], [22.0, 19.0], [15, 19], 
		[15.0, 14.5], [15, 10], [22.0, 10.0], 
		[29, 10],[29.0, 14.5], ]);
}

module Outage_contour10x26_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x26_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x26(steps=2) {
	difference() {
		union() {
			Outage_contour10x26_skeleton();
			Outage_contour10x26_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x26_additive_curves(steps);
	}
}

module Outage_chunk10x26(steps=2) {
	difference() {
		Outage_contour00x26(steps);
		scale([1,1,1.1]) Outage_contour10x26(steps);
	}
}

Outage_bbox0x26=[[5, 0], [42, 45]];

module Outage_letter0x26(detail=2) {
	Outage_chunk10x26(steps=detail);
} //end skeleton

module Outage_contour00x27_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[13, 33], [13, 33], [13.0, 32.5], 
		[13, 32], [12, 32], [9.0, 32.0], 
		[6, 32], [6, 32], [5.5, 32.5], 
		[5, 33], [5, 33], [4.5, 40.5], 
		[4, 48], [4, 49], [4.5, 49.0], 
		[5, 49], [5, 49], [9.0, 49.0], 
		[13, 49], [14, 49], [14.0, 49.0], 
		[14, 49], [14, 48], [13.5, 40.5], 
		 ]);
}

module Outage_contour00x27_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([6, 32], [6, 32], [5.5, 32.5],steps,10);
	BezConic([5.5, 32.5], [5, 33], [5, 33],steps,10);
	BezConic([4.5, 49.0], [5, 49], [5, 49],steps,10);
	BezConic([13, 49], [14, 49], [14.0, 49.0],steps,10);
}
}

module Outage_contour00x27_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([13, 33], [13, 33], [13.0, 32.5],steps,10);
	BezConic([13.0, 32.5], [13, 32], [12, 32],steps,10);
	BezConic([4, 48], [4, 49], [4.5, 49.0],steps,10);
	BezConic([14.0, 49.0], [14, 49], [14, 48],steps,10);
}
}

module Outage_contour00x27(steps=2) {
	difference() {
		union() {
			Outage_contour00x27_skeleton();
			Outage_contour00x27_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x27_subtractive_curves(steps);
	}
}

module Outage_chunk10x27(steps=2) {
	difference() {
		Outage_contour00x27(steps);
		
	}
}

Outage_bbox0x27=[[4, 32], [14, 49]];

module Outage_letter0x27(detail=2) {
	Outage_chunk10x27(steps=detail);
} //end skeleton

module Outage_contour00x28_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[12, 60], [12.5, 60.0], [13, 60], 
		[13.5, 60.0], [14, 60], [15.0, 60.0], 
		[16, 60], [16.0, 60.0], [16, 60], 
		[16.5, 60.0], [17, 60], [17.5, 60.0], 
		[18, 60], [19.5, 60.0], [21, 60], 
		[21.5, 60.0], [22, 60], [23, 60], 
		[23.5, 59.5], [24, 59], [24, 59], 
		[24.0, 58.0], [24, 57], [24.0, 54.5], 
		[24, 52], [24.0, 51.5], [24, 51], 
		[24, 50], [23.5, 49.5], [23, 49], 
		[22, 49], [21.5, 49.0], [21, 49], 
		[19.0, 49.0], [17, 49], [16, 49], 
		[16.0, 49.0], [16, 49], [16, 48], 
		[16.0, 22.5], [16, -3], [16, -4], 
		[16.0, -4.5], [16, -5], [17, -5], 
		[19.0, -5.0], [21, -5], [21.5, -5.0], 
		[22, -5], [23, -5], [23.5, -5.0], 
		[24, -5], [24, -6], [24.0, -6.5], 
		[24, -7], [24.0, -10.0], [24, -13], 
		[24.0, -13.5], [24, -14], [24, -14], 
		[23.5, -14.5], [23, -15], [22, -15], 
		[21.5, -15.0], [21, -15], [19.5, -15.0], 
		[18, -15], [17.5, -15.0], [17, -15], 
		[16.5, -15.0], [16, -15], [16.0, -15.0], 
		[16, -15], [15.0, -15.0], [14, -15], 
		[13.5, -15.0], [13, -15], [12.5, -15.0], 
		[12, -15], [11, -15], [9.5, -14.5], 
		[8, -14], [7.0, -13.0], [6, -12], 
		[5.5, -10.5], [5, -9], [5, -7], 
		[5.0, -7.0], [5, -7], [5.0, -6.5], 
		[5, -6], [5.0, -5.0], [5, -4], 
		[5.0, -3.0], [5, -2], [5.0, -1.0], 
		[5, 0], [5.0, 0.5], [5, 1], 
		[5.0, 22.5], [5, 44], [5.0, 44.5], 
		[5, 45], [5.0, 45.5], [5, 46], 
		[5.0, 48.0], [5, 50], [5.0, 50.5], 
		[5, 51], [5.0, 51.5], [5, 52], 
		[5.0, 52.0], [5, 52], [5, 54], 
		[5.5, 55.5], [6, 57], [7.0, 58.0], 
		[8, 59], [9.5, 59.5], [11, 60], 
		 ]);
}

module Outage_contour00x28_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([23.5, 59.5], [24, 59], [24, 59],steps,10);
	BezConic([17, 49], [16, 49], [16.0, 49.0],steps,10);
	BezConic([16, -3], [16, -4], [16.0, -4.5],steps,10);
	BezConic([16.0, -4.5], [16, -5], [17, -5],steps,10);
	BezConic([22, -5], [23, -5], [23.5, -5.0],steps,10);
}
}

module Outage_contour00x28_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([22, 60], [23, 60], [23.5, 59.5],steps,10);
	BezConic([24, 51], [24, 50], [23.5, 49.5],steps,10);
	BezConic([23.5, 49.5], [23, 49], [22, 49],steps,10);
	BezConic([16.0, 49.0], [16, 49], [16, 48],steps,10);
	BezConic([23.5, -5.0], [24, -5], [24, -6],steps,10);
	BezConic([24, -14], [24, -14], [23.5, -14.5],steps,10);
	BezConic([23.5, -14.5], [23, -15], [22, -15],steps,10);
	BezConic([12, -15], [11, -15], [9.5, -14.5],steps,10);
	BezConic([9.5, -14.5], [8, -14], [7.0, -13.0],steps,10);
	BezConic([7.0, -13.0], [6, -12], [5.5, -10.5],steps,10);
	BezConic([5.5, -10.5], [5, -9], [5, -7],steps,10);
	BezConic([5, 52], [5, 54], [5.5, 55.5],steps,10);
	BezConic([5.5, 55.5], [6, 57], [7.0, 58.0],steps,10);
	BezConic([7.0, 58.0], [8, 59], [9.5, 59.5],steps,10);
	BezConic([9.5, 59.5], [11, 60], [12, 60],steps,10);
}
}

module Outage_contour00x28(steps=2) {
	difference() {
		union() {
			Outage_contour00x28_skeleton();
			Outage_contour00x28_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x28_subtractive_curves(steps);
	}
}

module Outage_chunk10x28(steps=2) {
	difference() {
		Outage_contour00x28(steps);
		
	}
}

Outage_bbox0x28=[[5, -15], [24, 60]];

module Outage_letter0x28(detail=2) {
	Outage_chunk10x28(steps=detail);
} //end skeleton

module Outage_contour00x29_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[15, 60], [17, 60], [18.5, 59.5], 
		[20, 59], [21.0, 58.0], [22, 57], 
		[22.5, 55.5], [23, 54], [23, 52], 
		[23.0, 52.0], [23, 52], [23.0, 51.5], 
		[23, 51], [23.0, 50.5], [23, 50], 
		[23.0, 48.0], [23, 46], [23.0, 45.5], 
		[23, 45], [23.0, 44.5], [23, 44], 
		[23.0, 22.5], [23, 1], [23.0, 0.5], 
		[23, 0], [23.0, -1.0], [23, -2], 
		[23.0, -3.0], [23, -4], [23.0, -5.0], 
		[23, -6], [23.0, -6.5], [23, -7], 
		[23.0, -7.0], [23, -7], [23, -9], 
		[22.5, -10.5], [22, -12], [21.0, -13.0], 
		[20, -14], [18.5, -14.5], [17, -15], 
		[15, -15], [15.0, -15.0], [15, -15], 
		[14.5, -15.0], [14, -15], [13.0, -15.0], 
		[12, -15], [12.0, -15.0], [12, -15], 
		[11.5, -15.0], [11, -15], [10.5, -15.0], 
		[10, -15], [8.5, -15.0], [7, -15], 
		[6.5, -15.0], [6, -15], [5, -15], 
		[4.5, -14.5], [4, -14], [4, -14], 
		[4.0, -13.5], [4, -13], [4.0, -10.0], 
		[4, -7], [4.0, -6.5], [4, -6], 
		[4, -5], [4.5, -5.0], [5, -5], 
		[6, -5], [6.5, -5.0], [7, -5], 
		[9.0, -5.0], [11, -5], [12, -5], 
		[12.0, -4.5], [12, -4], [12, -3], 
		[12.0, 22.5], [12, 48], [12, 49], 
		[12.0, 49.0], [12, 49], [11, 49], 
		[9.0, 49.0], [7, 49], [6.5, 49.0], 
		[6, 49], [5, 49], [4.5, 49.5], 
		[4, 50], [4, 51], [4.0, 51.5], 
		[4, 52], [4.0, 54.5], [4, 57], 
		[4.0, 58.0], [4, 59], [4, 59], 
		[4.5, 59.5], [5, 60], [6, 60], 
		[6.5, 60.0], [7, 60], [8.5, 60.0], 
		[10, 60], [10.5, 60.0], [11, 60], 
		[11.5, 60.0], [12, 60], [12.0, 60.0], 
		[12, 60], [13.0, 60.0], [14, 60], 
		[14.5, 60.0], [15, 60], [15.0, 60.0], 
		[15, 60],[15.0, 60.0], ]);
}

module Outage_contour00x29_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([4.5, -14.5], [4, -14], [4, -14],steps,10);
	BezConic([4.5, -5.0], [5, -5], [6, -5],steps,10);
	BezConic([11, -5], [12, -5], [12.0, -4.5],steps,10);
	BezConic([12.0, -4.5], [12, -4], [12, -3],steps,10);
	BezConic([12, 48], [12, 49], [12.0, 49.0],steps,10);
	BezConic([12.0, 49.0], [12, 49], [11, 49],steps,10);
	BezConic([4, 59], [4, 59], [4.5, 59.5],steps,10);
}
}

module Outage_contour00x29_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([15, 60], [17, 60], [18.5, 59.5],steps,10);
	BezConic([18.5, 59.5], [20, 59], [21.0, 58.0],steps,10);
	BezConic([21.0, 58.0], [22, 57], [22.5, 55.5],steps,10);
	BezConic([22.5, 55.5], [23, 54], [23, 52],steps,10);
	BezConic([23, -7], [23, -9], [22.5, -10.5],steps,10);
	BezConic([22.5, -10.5], [22, -12], [21.0, -13.0],steps,10);
	BezConic([21.0, -13.0], [20, -14], [18.5, -14.5],steps,10);
	BezConic([18.5, -14.5], [17, -15], [15, -15],steps,10);
	BezConic([6, -15], [5, -15], [4.5, -14.5],steps,10);
	BezConic([4, -6], [4, -5], [4.5, -5.0],steps,10);
	BezConic([6, 49], [5, 49], [4.5, 49.5],steps,10);
	BezConic([4.5, 49.5], [4, 50], [4, 51],steps,10);
	BezConic([4.5, 59.5], [5, 60], [6, 60],steps,10);
}
}

module Outage_contour00x29(steps=2) {
	difference() {
		union() {
			Outage_contour00x29_skeleton();
			Outage_contour00x29_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x29_subtractive_curves(steps);
	}
}

module Outage_chunk10x29(steps=2) {
	difference() {
		Outage_contour00x29(steps);
		
	}
}

Outage_bbox0x29=[[4, -15], [23, 60]];

module Outage_letter0x29(detail=2) {
	Outage_chunk10x29(steps=detail);
} //end skeleton

module Outage_contour00x2a_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[23, 42], [23, 42], [23.0, 41.5], 
		[23, 41], [23, 41], [19.5, 40.5], 
		[16, 40], [18.5, 37.5], [21, 35], 
		[21, 35], [21.0, 34.5], [21, 34], 
		[21, 34], [19.5, 32.5], [18, 31], 
		[17, 31], [17.0, 31.0], [17, 31], 
		[16, 31], [14.5, 34.0], [13, 37], 
		[11.5, 34.0], [10, 31], [10, 31], 
		[9.5, 30.5], [9, 30], [9, 31], 
		[7.0, 32.0], [5, 33], [4, 34], 
		[5, 34], [7.5, 36.5], [10, 39], 
		[6.5, 39.5], [3, 40], [3, 40], 
		[2.5, 40.5], [2, 41], [2, 42], 
		[2.5, 43.5], [3, 45], [4, 46], 
		[4.0, 46.0], [4, 46], [5, 46], 
		[8.0, 44.5], [11, 43], [10.5, 46.5], 
		[10, 50], [10, 50], [10.0, 50.5], 
		[10, 51], [11, 51], [13.0, 51.0], 
		[15, 51], [15, 51], [15.5, 50.5], 
		[16, 50], [16, 50], [15.5, 46.5], 
		[15, 43], [17.5, 45.0], [20, 47], 
		[21, 47], [21.5, 47.0], [22, 47], 
		[22, 46], [22.5, 44.0], [23, 42], 
		[23.0, 42.0], ]);
}

module Outage_contour00x2a_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([23.0, 41.5], [23, 41], [23, 41],steps,10);
	BezConic([21.0, 34.5], [21, 34], [21, 34],steps,10);
	BezConic([18, 31], [17, 31], [17.0, 31.0],steps,10);
	BezConic([17.0, 31.0], [17, 31], [16, 31],steps,10);
	BezConic([3, 40], [3, 40], [2.5, 40.5],steps,10);
	BezConic([3, 45], [4, 46], [4.0, 46.0],steps,10);
	BezConic([4.0, 46.0], [4, 46], [5, 46],steps,10);
	BezConic([10, 50], [10, 50], [10.0, 50.5],steps,10);
	BezConic([15.5, 50.5], [16, 50], [16, 50],steps,10);
	BezConic([20, 47], [21, 47], [21.5, 47.0],steps,10);
}
}

module Outage_contour00x2a_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([23, 42], [23, 42], [23.0, 41.5],steps,10);
	BezConic([21, 35], [21, 35], [21.0, 34.5],steps,10);
	BezConic([10, 31], [10, 31], [9.5, 30.5],steps,10);
	BezConic([9.5, 30.5], [9, 30], [9, 31],steps,10);
	BezConic([5, 33], [4, 34], [5, 34],steps,10);
	BezConic([2.5, 40.5], [2, 41], [2, 42],steps,10);
	BezConic([10.0, 50.5], [10, 51], [11, 51],steps,10);
	BezConic([15, 51], [15, 51], [15.5, 50.5],steps,10);
	BezConic([21.5, 47.0], [22, 47], [22, 46],steps,10);
}
}

module Outage_contour00x2a(steps=2) {
	difference() {
		union() {
			Outage_contour00x2a_skeleton();
			Outage_contour00x2a_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x2a_subtractive_curves(steps);
	}
}

module Outage_chunk10x2a(steps=2) {
	difference() {
		Outage_contour00x2a(steps);
		
	}
}

Outage_bbox0x2a=[[2, 30], [23, 51]];

module Outage_letter0x2a(detail=2) {
	Outage_chunk10x2a(steps=detail);
} //end skeleton

module Outage_contour00x2b_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[39, 16], [39, 16], [38.5, 15.5], 
		[38, 15], [38, 15], [32.5, 15.0], 
		[27, 15], [27, 15], [26.5, 14.5], 
		[26, 14], [26, 14], [26.0, 8.5], 
		[26, 3], [26, 2], [25.5, 1.5], 
		[25, 1], [25, 1], [20.5, 1.0], 
		[16, 1], [15, 1], [15.0, 1.5], 
		[15, 2], [15, 3], [15.0, 8.5], 
		[15, 14], [15, 14], [14.5, 14.5], 
		[14, 15], [14, 15], [8.5, 15.0], 
		[3, 15], [2, 15], [2.0, 15.5], 
		[2, 16], [2, 16], [2.0, 20.5], 
		[2, 25], [2, 26], [3, 26], 
		[8.5, 26.0], [14, 26], [14, 26], 
		[14.5, 26.5], [15, 27], [15, 27], 
		[15.0, 32.5], [15, 38], [15, 38], 
		[15.0, 38.5], [15, 39], [16, 39], 
		[20.5, 39.0], [25, 39], [25, 39], 
		[25.5, 38.5], [26, 38], [26, 38], 
		[26.0, 32.5], [26, 27], [26, 27], 
		[26.5, 26.5], [27, 26], [27, 26], 
		[32.5, 26.0], [38, 26], [38, 26], 
		[38.5, 25.5], [39, 25], [39, 25], 
		[39.0, 20.5], ]);
}

module Outage_contour00x2b_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([38.5, 15.5], [38, 15], [38, 15],steps,10);
	BezConic([26.5, 14.5], [26, 14], [26, 14],steps,10);
	BezConic([25.5, 1.5], [25, 1], [25, 1],steps,10);
	BezConic([15.0, 1.5], [15, 2], [15, 3],steps,10);
	BezConic([15, 14], [15, 14], [14.5, 14.5],steps,10);
	BezConic([14.5, 14.5], [14, 15], [14, 15],steps,10);
	BezConic([2.0, 15.5], [2, 16], [2, 16],steps,10);
	BezConic([14, 26], [14, 26], [14.5, 26.5],steps,10);
	BezConic([14.5, 26.5], [15, 27], [15, 27],steps,10);
	BezConic([15, 38], [15, 38], [15.0, 38.5],steps,10);
	BezConic([25.5, 38.5], [26, 38], [26, 38],steps,10);
	BezConic([26.5, 26.5], [27, 26], [27, 26],steps,10);
	BezConic([38.5, 25.5], [39, 25], [39, 25],steps,10);
}
}

module Outage_contour00x2b_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39, 16], [39, 16], [38.5, 15.5],steps,10);
	BezConic([27, 15], [27, 15], [26.5, 14.5],steps,10);
	BezConic([26, 3], [26, 2], [25.5, 1.5],steps,10);
	BezConic([16, 1], [15, 1], [15.0, 1.5],steps,10);
	BezConic([3, 15], [2, 15], [2.0, 15.5],steps,10);
	BezConic([2, 25], [2, 26], [3, 26],steps,10);
	BezConic([15.0, 38.5], [15, 39], [16, 39],steps,10);
	BezConic([25, 39], [25, 39], [25.5, 38.5],steps,10);
	BezConic([26, 27], [26, 27], [26.5, 26.5],steps,10);
	BezConic([38, 26], [38, 26], [38.5, 25.5],steps,10);
}
}

module Outage_contour00x2b(steps=2) {
	difference() {
		union() {
			Outage_contour00x2b_skeleton();
			Outage_contour00x2b_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x2b_subtractive_curves(steps);
	}
}

module Outage_chunk10x2b(steps=2) {
	difference() {
		Outage_contour00x2b(steps);
		
	}
}

Outage_bbox0x2b=[[2, 1], [39, 39]];

module Outage_letter0x2b(detail=2) {
	Outage_chunk10x2b(steps=detail);
} //end skeleton

module Outage_contour00x2c_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[14, 11], [16, 11], [16, 10], 
		[16.0, 6.5], [16, 3], [16.0, 2.0], 
		[16, 1], [16, 1], [15.5, 0.0], 
		[15, -1], [15, -1], [13.5, -3.0], 
		[12, -5], [12, -5], [11.5, -5.5], 
		[11, -6], [11, -6], [8.5, -6.0], 
		[6, -6], [6, -6], [5.5, -5.5], 
		[5, -5], [6, -5], [7.0, -3.0], 
		[8, -1], [9, -1], [9.0, -0.5], 
		[9, 0], [8, 0], [7.0, 0.0], 
		[6, 0], [4, 0], [4, 1], 
		[4.0, 5.5], [4, 10], [4, 11], 
		[6, 11], [10.0, 11.0], [14, 11], 
		[14.0, 11.0], ]);
}

module Outage_contour00x2c_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([15.5, 0.0], [15, -1], [15, -1],steps,10);
	BezConic([11.5, -5.5], [11, -6], [11, -6],steps,10);
	BezConic([6, -6], [6, -6], [5.5, -5.5],steps,10);
	BezConic([8, -1], [9, -1], [9.0, -0.5],steps,10);
	BezConic([9.0, -0.5], [9, 0], [8, 0],steps,10);
}
}

module Outage_contour00x2c_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([14, 11], [16, 11], [16, 10],steps,10);
	BezConic([16, 1], [16, 1], [15.5, 0.0],steps,10);
	BezConic([12, -5], [12, -5], [11.5, -5.5],steps,10);
	BezConic([5.5, -5.5], [5, -5], [6, -5],steps,10);
	BezConic([6, 0], [4, 0], [4, 1],steps,10);
	BezConic([4, 10], [4, 11], [6, 11],steps,10);
}
}

module Outage_contour00x2c(steps=2) {
	difference() {
		union() {
			Outage_contour00x2c_skeleton();
			Outage_contour00x2c_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x2c_subtractive_curves(steps);
	}
}

module Outage_chunk10x2c(steps=2) {
	difference() {
		Outage_contour00x2c(steps);
		
	}
}

Outage_bbox0x2c=[[4, -6], [16, 11]];

module Outage_letter0x2c(detail=2) {
	Outage_chunk10x2c(steps=detail);
} //end skeleton

module Outage_contour00x2d_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[21, 16], [21, 16], [21.0, 15.5], 
		[21, 15], [20, 15], [13.0, 15.0], 
		[6, 15], [6, 15], [5.5, 15.5], 
		[5, 16], [5, 16], [5.0, 20.5], 
		[5, 25], [5, 26], [6, 26], 
		[13.0, 26.0], [20, 26], [21, 26], 
		[21.0, 25.5], [21, 25], [21, 25], 
		[21.0, 20.5], ]);
}

module Outage_contour00x2d_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([6, 15], [6, 15], [5.5, 15.5],steps,10);
	BezConic([5.5, 15.5], [5, 16], [5, 16],steps,10);
	BezConic([21.0, 25.5], [21, 25], [21, 25],steps,10);
}
}

module Outage_contour00x2d_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([21, 16], [21, 16], [21.0, 15.5],steps,10);
	BezConic([21.0, 15.5], [21, 15], [20, 15],steps,10);
	BezConic([5, 25], [5, 26], [6, 26],steps,10);
	BezConic([20, 26], [21, 26], [21.0, 25.5],steps,10);
}
}

module Outage_contour00x2d(steps=2) {
	difference() {
		union() {
			Outage_contour00x2d_skeleton();
			Outage_contour00x2d_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x2d_subtractive_curves(steps);
	}
}

module Outage_chunk10x2d(steps=2) {
	difference() {
		Outage_contour00x2d(steps);
		
	}
}

Outage_bbox0x2d=[[5, 15], [21, 26]];

module Outage_letter0x2d(detail=2) {
	Outage_chunk10x2d(steps=detail);
} //end skeleton

module Outage_contour00x2e_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[15, 11], [16, 11], [16, 10], 
		[16.0, 5.5], [16, 1], [16, 0], 
		[15, 0], [10.5, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 5.5], 
		[5, 10], [5, 11], [6, 11], 
		[10.5, 11.0], [15, 11], [15.0, 11.0], 
		 ]);
}

module Outage_contour00x2e_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour00x2e_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([15, 11], [16, 11], [16, 10],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 10], [5, 11], [6, 11],steps,10);
}
}

module Outage_contour00x2e(steps=2) {
	difference() {
		union() {
			Outage_contour00x2e_skeleton();
			Outage_contour00x2e_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x2e_subtractive_curves(steps);
	}
}

module Outage_chunk10x2e(steps=2) {
	difference() {
		Outage_contour00x2e(steps);
		
	}
}

Outage_bbox0x2e=[[5, 0], [16, 11]];

module Outage_letter0x2e(detail=2) {
	Outage_chunk10x2e(steps=detail);
} //end skeleton

module Outage_contour00x2f_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[22, 49], [23, 49], [23.0, 48.5], 
		[23, 48], [23, 48], [17.5, 21.5], 
		[12, -5], [12, -6], [11.5, -6.0], 
		[11, -6], [11, -6], [7.0, -5.0], 
		[3, -4], [2, -4], [2.0, -3.5], 
		[2, -3], [2, -3], [7.5, 23.5], 
		[13, 50], [13, 50], [13.5, 50.5], 
		[14, 51], [14, 51], [18.0, 50.0], 
		[22, 49],[22.0, 49.0], ]);
}

module Outage_contour00x2f_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([23.0, 48.5], [23, 48], [23, 48],steps,10);
	BezConic([11.5, -6.0], [11, -6], [11, -6],steps,10);
	BezConic([2.0, -3.5], [2, -3], [2, -3],steps,10);
	BezConic([13, 50], [13, 50], [13.5, 50.5],steps,10);
	BezConic([13.5, 50.5], [14, 51], [14, 51],steps,10);
}
}

module Outage_contour00x2f_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([22, 49], [23, 49], [23.0, 48.5],steps,10);
	BezConic([12, -5], [12, -6], [11.5, -6.0],steps,10);
	BezConic([3, -4], [2, -4], [2.0, -3.5],steps,10);
}
}

module Outage_contour00x2f(steps=2) {
	difference() {
		union() {
			Outage_contour00x2f_skeleton();
			Outage_contour00x2f_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x2f_subtractive_curves(steps);
	}
}

module Outage_chunk10x2f(steps=2) {
	difference() {
		Outage_contour00x2f(steps);
		
	}
}

Outage_bbox0x2f=[[2, -6], [23, 51]];

module Outage_letter0x2f(detail=2) {
	Outage_chunk10x2f(steps=detail);
} //end skeleton

module Outage_contour00x30_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[32, 45], [33, 45], [34.5, 44.5], 
		[36, 44], [37.0, 43.0], [38, 42], 
		[38.5, 40.5], [39, 39], [39, 37], 
		[39.0, 22.0], [39, 7], [39, 6], 
		[38.5, 4.5], [38, 3], [37.0, 2.0], 
		[36, 1], [34.5, 0.5], [33, 0], 
		[32, 0], [28.5, 0.0], [25, 0], 
		[24.0, 0.0], [23, 0], [22.0, 0.0], 
		[21, 0], [19.5, 0.0], [18, 0], 
		[15.0, 0.0], [12, 0], [11, 0], 
		[9.5, 0.5], [8, 1], [7.0, 2.0], 
		[6, 3], [5.5, 4.5], [5, 6], 
		[5, 7], [5.0, 22.0], [5, 37], 
		[5, 39], [5.5, 40.5], [6, 42], 
		[7.0, 43.0], [8, 44], [9.5, 44.5], 
		[11, 45], [12, 45], [15.0, 45.0], 
		[18, 45], [19.5, 45.0], [21, 45], 
		[22.0, 45.0], [23, 45], [24.0, 45.0], 
		[25, 45],[28.5, 45.0], ]);
}

module Outage_contour00x30_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour00x30_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([32, 45], [33, 45], [34.5, 44.5],steps,10);
	BezConic([34.5, 44.5], [36, 44], [37.0, 43.0],steps,10);
	BezConic([37.0, 43.0], [38, 42], [38.5, 40.5],steps,10);
	BezConic([38.5, 40.5], [39, 39], [39, 37],steps,10);
	BezConic([39, 7], [39, 6], [38.5, 4.5],steps,10);
	BezConic([38.5, 4.5], [38, 3], [37.0, 2.0],steps,10);
	BezConic([37.0, 2.0], [36, 1], [34.5, 0.5],steps,10);
	BezConic([34.5, 0.5], [33, 0], [32, 0],steps,10);
	BezConic([12, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [12, 45],steps,10);
}
}

module Outage_contour00x30(steps=2) {
	difference() {
		union() {
			Outage_contour00x30_skeleton();
			Outage_contour00x30_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x30_subtractive_curves(steps);
	}
}

module Outage_contour10x30_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[28, 34], [22.0, 34.0], [16, 34], 
		[16.0, 22.5], [16, 11], [22.0, 11.0], 
		[28, 11],[28.0, 22.5], ]);
}

module Outage_contour10x30_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x30_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x30(steps=2) {
	difference() {
		union() {
			Outage_contour10x30_skeleton();
			Outage_contour10x30_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x30_additive_curves(steps);
	}
}

module Outage_chunk10x30(steps=2) {
	difference() {
		Outage_contour00x30(steps);
		scale([1,1,1.1]) Outage_contour10x30(steps);
	}
}

Outage_bbox0x30=[[5, 0], [39, 45]];

module Outage_letter0x30(detail=2) {
	Outage_chunk10x30(steps=detail);
} //end skeleton

module Outage_contour00x31_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[18, 45], [19, 45], [19, 44], 
		[19.0, 22.5], [19, 1], [19, 0], 
		[18, 0], [13.5, 0.0], [9, 0], 
		[8, 0], [8, 1], [8.0, 17.0], 
		[8, 33], [8, 33], [7.5, 33.0], 
		[7, 33], [7, 33], [5.5, 31.5], 
		[4, 30], [3, 30], [3.0, 30.0], 
		[3, 30], [3, 31], [3.0, 35.5], 
		[3, 40], [3, 40], [3.0, 40.5], 
		[3, 41], [4, 42], [5.5, 43.0], 
		[7, 44], [7, 44], [7.5, 44.5], 
		[8, 45], [9, 45], [9.5, 45.0], 
		[10, 45], [14.0, 45.0], [18, 45], 
		[18.0, 45.0], ]);
}

module Outage_contour00x31_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([8, 33], [8, 33], [7.5, 33.0],steps,10);
	BezConic([7.5, 33.0], [7, 33], [7, 33],steps,10);
	BezConic([4, 30], [3, 30], [3.0, 30.0],steps,10);
	BezConic([3.0, 30.0], [3, 30], [3, 31],steps,10);
	BezConic([3, 40], [3, 40], [3.0, 40.5],steps,10);
	BezConic([7, 44], [7, 44], [7.5, 44.5],steps,10);
}
}

module Outage_contour00x31_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([18, 45], [19, 45], [19, 44],steps,10);
	BezConic([19, 1], [19, 0], [18, 0],steps,10);
	BezConic([9, 0], [8, 0], [8, 1],steps,10);
	BezConic([3.0, 40.5], [3, 41], [4, 42],steps,10);
	BezConic([7.5, 44.5], [8, 45], [9, 45],steps,10);
}
}

module Outage_contour00x31(steps=2) {
	difference() {
		union() {
			Outage_contour00x31_skeleton();
			Outage_contour00x31_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x31_subtractive_curves(steps);
	}
}

module Outage_chunk10x31(steps=2) {
	difference() {
		Outage_contour00x31(steps);
		
	}
}

Outage_bbox0x31=[[3, 0], [19, 45]];

module Outage_letter0x31(detail=2) {
	Outage_chunk10x31(steps=detail);
} //end skeleton

module Outage_contour00x32_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[16, 18], [15, 18], [15, 17], 
		[15.0, 14.0], [15, 11], [15, 10], 
		[16, 10], [16.5, 10.0], [17, 10], 
		[27.5, 10.0], [38, 10], [38, 10], 
		[38.5, 9.5], [39, 9], [39, 9], 
		[39.0, 5.0], [39, 1], [39, 1], 
		[38.5, 0.5], [38, 0], [38, 0], 
		[27.5, 0.0], [17, 0], [16.0, 0.0], 
		[15, 0], [13.5, 0.0], [12, 0], 
		[12.0, 0.0], [12, 0], [9.0, 0.0], 
		[6, 0], [5, 0], [5, 1], 
		[5.0, 4.0], [5, 7], [5.0, 7.0], 
		[5, 7], [5.0, 7.5], [5, 8], 
		[5.0, 13.5], [5, 19], [5.0, 19.5], 
		[5, 20], [5, 21], [5.5, 22.5], 
		[6, 24], [7.0, 25.0], [8, 26], 
		[9.5, 26.5], [11, 27], [12, 27], 
		[13.5, 27.0], [15, 27], [16.0, 27.0], 
		[17, 27], [20.5, 27.0], [24, 27], 
		[25.5, 27.0], [27, 27], [28, 27], 
		[28.5, 27.5], [29, 28], [29, 28], 
		[29.0, 30.5], [29, 33], [29, 34], 
		[28.5, 34.5], [28, 35], [27, 35], 
		[25.5, 35.0], [24, 35], [15.5, 35.0], 
		[7, 35], [7, 35], [6.5, 35.0], 
		[6, 35], [6, 36], [6.0, 40.0], 
		[6, 44], [6, 44], [6.5, 44.5], 
		[7, 45], [7, 45], [16.5, 45.0], 
		[26, 45], [27.5, 45.0], [29, 45], 
		[30.0, 45.0], [31, 45], [33, 45], 
		[34.0, 44.5], [35, 44], [36.5, 43.0], 
		[38, 42], [38.5, 40.5], [39, 39], 
		[39, 37], [39.0, 37.0], [39, 37], 
		[39.0, 36.5], [39, 36], [39, 35], 
		[39, 35], [39.0, 27.0], [39, 19], 
		[39, 18], [38.5, 18.0], [38, 18], 
		[38, 18], [34.5, 18.0], [31, 18], 
		[30.5, 18.0], [30, 18], [29.5, 18.0], 
		[29, 18], [27.5, 18.0], [26, 18], 
		[21.5, 18.0], [17, 18], [16.5, 18.0], 
		[16, 18],[16.0, 18.0], ]);
}

module Outage_contour00x32_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([16, 18], [15, 18], [15, 17],steps,10);
	BezConic([15, 11], [15, 10], [16, 10],steps,10);
	BezConic([38.5, 9.5], [39, 9], [39, 9],steps,10);
	BezConic([38.5, 0.5], [38, 0], [38, 0],steps,10);
	BezConic([27, 27], [28, 27], [28.5, 27.5],steps,10);
	BezConic([28.5, 27.5], [29, 28], [29, 28],steps,10);
	BezConic([29, 33], [29, 34], [28.5, 34.5],steps,10);
	BezConic([28.5, 34.5], [28, 35], [27, 35],steps,10);
	BezConic([7, 35], [7, 35], [6.5, 35.0],steps,10);
	BezConic([6, 44], [6, 44], [6.5, 44.5],steps,10);
	BezConic([6.5, 44.5], [7, 45], [7, 45],steps,10);
	BezConic([39, 36], [39, 35], [39, 35],steps,10);
	BezConic([38.5, 18.0], [38, 18], [38, 18],steps,10);
}
}

module Outage_contour00x32_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([38, 10], [38, 10], [38.5, 9.5],steps,10);
	BezConic([39, 1], [39, 1], [38.5, 0.5],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 20], [5, 21], [5.5, 22.5],steps,10);
	BezConic([5.5, 22.5], [6, 24], [7.0, 25.0],steps,10);
	BezConic([7.0, 25.0], [8, 26], [9.5, 26.5],steps,10);
	BezConic([9.5, 26.5], [11, 27], [12, 27],steps,10);
	BezConic([6.5, 35.0], [6, 35], [6, 36],steps,10);
	BezConic([31, 45], [33, 45], [34.0, 44.5],steps,10);
	BezConic([34.0, 44.5], [35, 44], [36.5, 43.0],steps,10);
	BezConic([36.5, 43.0], [38, 42], [38.5, 40.5],steps,10);
	BezConic([38.5, 40.5], [39, 39], [39, 37],steps,10);
	BezConic([39, 19], [39, 18], [38.5, 18.0],steps,10);
}
}

module Outage_contour00x32(steps=2) {
	difference() {
		union() {
			Outage_contour00x32_skeleton();
			Outage_contour00x32_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x32_additive_curves(steps);
	}
}

module Outage_chunk00x32(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x32(steps);
	}
}

Outage_bbox0x32=[[5, 0], [39, 45]];

module Outage_letter0x32(detail=2) {
	Outage_chunk00x32(steps=detail);
} //end skeleton

module Outage_contour00x33_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[37, 24], [36, 24], [36.0, 23.5], 
		[36, 23], [36, 22], [36, 22], 
		[36.0, 21.5], [36, 21], [37, 21], 
		[37.0, 20.5], [37, 20], [37.5, 19.5], 
		[38, 19], [38.5, 18.5], [39, 18], 
		[39, 18], [39.0, 17.5], [39, 17], 
		[39, 16], [39.0, 11.5], [39, 7], 
		[39, 6], [38.5, 4.5], [38, 3], 
		[37.0, 2.0], [36, 1], [34.5, 0.5], 
		[33, 0], [32, 0], [27.0, 0.0], 
		[22, 0], [15.5, 0.0], [9, 0], 
		[7.5, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 2.5], [5, 4], 
		[5.0, 4.5], [5, 5], [5.0, 7.0], 
		[5, 9], [5, 9], [5.5, 9.5], 
		[6, 10], [6, 10], [8.5, 10.0], 
		[11, 10], [17.0, 10.0], [23, 10], 
		[25.5, 10.0], [28, 10], [28, 10], 
		[28.5, 10.0], [29, 10], [29, 11], 
		[29.0, 14.0], [29, 17], [29, 17], 
		[28.5, 17.5], [28, 18], [28, 18], 
		[25.5, 18.0], [23, 18], [18.5, 18.0], 
		[14, 18], [12.0, 18.0], [10, 18], 
		[10, 18], [9.5, 18.0], [9, 18], 
		[9, 19], [9.0, 22.5], [9, 26], 
		[9, 26], [9.5, 26.5], [10, 27], 
		[10, 27], [16.5, 27.0], [23, 27], 
		[25.5, 27.0], [28, 27], [28, 27], 
		[28.5, 27.5], [29, 28], [29, 28], 
		[29.0, 31.0], [29, 34], [29, 34], 
		[28.5, 34.5], [28, 35], [28, 35], 
		[17.0, 35.0], [6, 35], [6, 35], 
		[5.5, 35.5], [5, 36], [5, 36], 
		[5.0, 40.0], [5, 44], [5, 45], 
		[6, 45], [19.0, 45.0], [32, 45], 
		[33, 45], [34.5, 44.5], [36, 44], 
		[37.0, 43.0], [38, 42], [38.5, 40.5], 
		[39, 39], [39, 37], [39.0, 33.0], 
		[39, 29], [39, 28], [39.0, 27.5], 
		[39, 27], [39, 27], [38.0, 26.0], 
		[37, 25],[37.0, 24.5], ]);
}

module Outage_contour00x33_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([37, 24], [36, 24], [36.0, 23.5],steps,10);
	BezConic([36.0, 23.5], [36, 23], [36, 22],steps,10);
	BezConic([36.0, 21.5], [36, 21], [37, 21],steps,10);
	BezConic([39.0, 17.5], [39, 17], [39, 16],steps,10);
	BezConic([5, 9], [5, 9], [5.5, 9.5],steps,10);
	BezConic([5.5, 9.5], [6, 10], [6, 10],steps,10);
	BezConic([28, 10], [28, 10], [28.5, 10.0],steps,10);
	BezConic([28.5, 10.0], [29, 10], [29, 11],steps,10);
	BezConic([29, 17], [29, 17], [28.5, 17.5],steps,10);
	BezConic([28.5, 17.5], [28, 18], [28, 18],steps,10);
	BezConic([10, 18], [10, 18], [9.5, 18.0],steps,10);
	BezConic([9, 26], [9, 26], [9.5, 26.5],steps,10);
	BezConic([9.5, 26.5], [10, 27], [10, 27],steps,10);
	BezConic([28, 27], [28, 27], [28.5, 27.5],steps,10);
	BezConic([28.5, 27.5], [29, 28], [29, 28],steps,10);
	BezConic([29, 34], [29, 34], [28.5, 34.5],steps,10);
	BezConic([28.5, 34.5], [28, 35], [28, 35],steps,10);
	BezConic([6, 35], [6, 35], [5.5, 35.5],steps,10);
	BezConic([5.5, 35.5], [5, 36], [5, 36],steps,10);
	BezConic([39, 29], [39, 28], [39.0, 27.5],steps,10);
	BezConic([39.0, 27.5], [39, 27], [39, 27],steps,10);
}
}

module Outage_contour00x33_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([36, 22], [36, 22], [36.0, 21.5],steps,10);
	BezConic([39, 18], [39, 18], [39.0, 17.5],steps,10);
	BezConic([39, 7], [39, 6], [38.5, 4.5],steps,10);
	BezConic([38.5, 4.5], [38, 3], [37.0, 2.0],steps,10);
	BezConic([37.0, 2.0], [36, 1], [34.5, 0.5],steps,10);
	BezConic([34.5, 0.5], [33, 0], [32, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([9.5, 18.0], [9, 18], [9, 19],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([32, 45], [33, 45], [34.5, 44.5],steps,10);
	BezConic([34.5, 44.5], [36, 44], [37.0, 43.0],steps,10);
	BezConic([37.0, 43.0], [38, 42], [38.5, 40.5],steps,10);
	BezConic([38.5, 40.5], [39, 39], [39, 37],steps,10);
}
}

module Outage_contour00x33(steps=2) {
	difference() {
		union() {
			Outage_contour00x33_skeleton();
			Outage_contour00x33_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x33_additive_curves(steps);
	}
}

module Outage_chunk00x33(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x33(steps);
	}
}

Outage_bbox0x33=[[5, 0], [39, 45]];

module Outage_letter0x33(detail=2) {
	Outage_chunk00x33(steps=detail);
} //end skeleton

module Outage_contour00x34_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[35, 45], [36, 45], [36.5, 44.5], 
		[37, 44], [37, 44], [37.0, 38.0], 
		[37, 32], [37.0, 30.0], [37, 28], 
		[37.0, 14.5], [37, 1], [37, 1], 
		[36.5, 0.5], [36, 0], [35, 0], 
		[30.5, 0.0], [26, 0], [26, 0], 
		[25.5, 0.5], [25, 1], [25, 1], 
		[25.0, 6.5], [25, 12], [25, 12], 
		[25.0, 12.5], [25, 13], [24, 13], 
		[17.0, 13.0], [10, 13], [8, 13], 
		[7.0, 13.5], [6, 14], [5.0, 15.0], 
		[4, 16], [3.0, 17.5], [2, 19], 
		[2, 20], [2.0, 23.5], [2, 27], 
		[2.0, 27.5], [2, 28], [2.0, 32.0], 
		[2, 36], [2.0, 36.5], [2, 37], 
		[2.0, 40.5], [2, 44], [2, 45], 
		[4, 45], [8.0, 45.0], [12, 45], 
		[14, 45], [14, 44], [14.0, 40.5], 
		[14, 37], [14.0, 35.5], [14, 34], 
		[14.0, 31.0], [14, 28], [14.0, 26.5], 
		[14, 25], [14, 25], [14.0, 24.5], 
		[14, 24], [15, 24], [19.5, 24.0], 
		[24, 24], [25, 24], [25.0, 24.5], 
		[25, 25], [25, 25], [25.0, 26.5], 
		[25, 28], [25.0, 29.0], [25, 30], 
		[25.0, 33.0], [25, 36], [25.0, 40.0], 
		[25, 44], [25, 44], [25.5, 44.5], 
		[26, 45], [26, 45], [30.5, 45.0], 
		[35, 45],[35.0, 45.0], ]);
}

module Outage_contour00x34_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([36.5, 44.5], [37, 44], [37, 44],steps,10);
	BezConic([26, 0], [26, 0], [25.5, 0.5],steps,10);
	BezConic([25.5, 0.5], [25, 1], [25, 1],steps,10);
	BezConic([25, 12], [25, 12], [25.0, 12.5],steps,10);
	BezConic([25.0, 12.5], [25, 13], [24, 13],steps,10);
	BezConic([14.0, 24.5], [14, 24], [15, 24],steps,10);
	BezConic([24, 24], [25, 24], [25.0, 24.5],steps,10);
	BezConic([25.0, 24.5], [25, 25], [25, 25],steps,10);
	BezConic([25, 44], [25, 44], [25.5, 44.5],steps,10);
	BezConic([25.5, 44.5], [26, 45], [26, 45],steps,10);
}
}

module Outage_contour00x34_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35, 45], [36, 45], [36.5, 44.5],steps,10);
	BezConic([37, 1], [37, 1], [36.5, 0.5],steps,10);
	BezConic([36.5, 0.5], [36, 0], [35, 0],steps,10);
	BezConic([10, 13], [8, 13], [7.0, 13.5],steps,10);
	BezConic([7.0, 13.5], [6, 14], [5.0, 15.0],steps,10);
	BezConic([5.0, 15.0], [4, 16], [3.0, 17.5],steps,10);
	BezConic([3.0, 17.5], [2, 19], [2, 20],steps,10);
	BezConic([2, 44], [2, 45], [4, 45],steps,10);
	BezConic([12, 45], [14, 45], [14, 44],steps,10);
	BezConic([14, 25], [14, 25], [14.0, 24.5],steps,10);
}
}

module Outage_contour00x34(steps=2) {
	difference() {
		union() {
			Outage_contour00x34_skeleton();
			Outage_contour00x34_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x34_additive_curves(steps);
	}
}

module Outage_chunk00x34(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x34(steps);
	}
}

Outage_bbox0x34=[[2, 0], [37, 45]];

module Outage_letter0x34(detail=2) {
	Outage_chunk00x34(steps=detail);
} //end skeleton

module Outage_contour00x35_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[32, 27], [33, 27], [34.5, 26.5], 
		[36, 26], [37.0, 25.0], [38, 24], 
		[38.5, 22.5], [39, 21], [39, 20], 
		[39.0, 19.5], [39, 19], [39.0, 13.5], 
		[39, 8], [39.0, 7.5], [39, 7], 
		[39, 6], [38.5, 4.5], [38, 3], 
		[37.0, 2.0], [36, 1], [34.5, 0.5], 
		[33, 0], [32, 0], [30.5, 0.0], 
		[29, 0], [27.5, 0.0], [26, 0], 
		[16.0, 0.0], [6, 0], [6, 0], 
		[5.5, 0.5], [5, 1], [5, 1], 
		[5.0, 5.0], [5, 9], [5, 9], 
		[5.5, 9.5], [6, 10], [6, 10], 
		[16.5, 10.0], [27, 10], [27.5, 10.0], 
		[28, 10], [28, 10], [28.5, 10.5], 
		[29, 11], [29, 11], [29.0, 14.0], 
		[29, 17], [29, 17], [28.5, 17.5], 
		[28, 18], [28, 18], [27.5, 18.0], 
		[27, 18], [22.5, 18.0], [18, 18], 
		[16.5, 18.0], [15, 18], [14.5, 18.0], 
		[14, 18], [13.5, 18.0], [13, 18], 
		[9.5, 18.0], [6, 18], [6, 18], 
		[5.5, 18.0], [5, 18], [5, 19], 
		[5.0, 31.5], [5, 44], [5, 45], 
		[6, 45], [9.5, 45.0], [13, 45], 
		[13.5, 45.0], [14, 45], [14.5, 45.0], 
		[15, 45], [16.5, 45.0], [18, 45], 
		[27.0, 45.0], [36, 45], [37, 45], 
		[37.5, 44.5], [38, 44], [38, 44], 
		[38.0, 40.0], [38, 36], [38, 35], 
		[37.5, 35.0], [37, 35], [36, 35], 
		[28.0, 35.0], [20, 35], [18.0, 35.0], 
		[16, 35], [16, 35], [15.5, 34.5], 
		[15, 34], [15, 33], [15.0, 30.5], 
		[15, 28], [15, 28], [15.5, 27.5], 
		[16, 27], [16, 27], [18.0, 27.0], 
		[20, 27], [23.0, 27.0], [26, 27], 
		[27.5, 27.0], [29, 27], [30.5, 27.0], 
		[32, 27],[32.0, 27.0], ]);
}

module Outage_contour00x35_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([6, 0], [6, 0], [5.5, 0.5],steps,10);
	BezConic([5.5, 0.5], [5, 1], [5, 1],steps,10);
	BezConic([5, 9], [5, 9], [5.5, 9.5],steps,10);
	BezConic([5.5, 9.5], [6, 10], [6, 10],steps,10);
	BezConic([28, 10], [28, 10], [28.5, 10.5],steps,10);
	BezConic([28.5, 10.5], [29, 11], [29, 11],steps,10);
	BezConic([29, 17], [29, 17], [28.5, 17.5],steps,10);
	BezConic([28.5, 17.5], [28, 18], [28, 18],steps,10);
	BezConic([6, 18], [6, 18], [5.5, 18.0],steps,10);
	BezConic([37.5, 44.5], [38, 44], [38, 44],steps,10);
	BezConic([37.5, 35.0], [37, 35], [36, 35],steps,10);
	BezConic([15.5, 34.5], [15, 34], [15, 33],steps,10);
	BezConic([15.5, 27.5], [16, 27], [16, 27],steps,10);
}
}

module Outage_contour00x35_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([32, 27], [33, 27], [34.5, 26.5],steps,10);
	BezConic([34.5, 26.5], [36, 26], [37.0, 25.0],steps,10);
	BezConic([37.0, 25.0], [38, 24], [38.5, 22.5],steps,10);
	BezConic([38.5, 22.5], [39, 21], [39, 20],steps,10);
	BezConic([39, 7], [39, 6], [38.5, 4.5],steps,10);
	BezConic([38.5, 4.5], [38, 3], [37.0, 2.0],steps,10);
	BezConic([37.0, 2.0], [36, 1], [34.5, 0.5],steps,10);
	BezConic([34.5, 0.5], [33, 0], [32, 0],steps,10);
	BezConic([5.5, 18.0], [5, 18], [5, 19],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([36, 45], [37, 45], [37.5, 44.5],steps,10);
	BezConic([38, 36], [38, 35], [37.5, 35.0],steps,10);
	BezConic([16, 35], [16, 35], [15.5, 34.5],steps,10);
	BezConic([15, 28], [15, 28], [15.5, 27.5],steps,10);
}
}

module Outage_contour00x35(steps=2) {
	difference() {
		union() {
			Outage_contour00x35_skeleton();
			Outage_contour00x35_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x35_additive_curves(steps);
	}
}

module Outage_chunk00x35(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x35(steps);
	}
}

Outage_bbox0x35=[[5, 0], [39, 45]];

module Outage_letter0x35(detail=2) {
	Outage_chunk00x35(steps=detail);
} //end skeleton

module Outage_contour00x36_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[32, 32], [33, 32], [34.5, 31.5], 
		[36, 31], [37.0, 30.0], [38, 29], 
		[38.5, 27.5], [39, 26], [39, 24], 
		[39.0, 15.5], [39, 7], [39, 6], 
		[38.5, 4.5], [38, 3], [37.0, 2.0], 
		[36, 1], [34.5, 0.5], [33, 0], 
		[32, 0], [22.5, 0.0], [13, 0], 
		[11, 0], [9.5, 0.5], [8, 1], 
		[7.0, 2.0], [6, 3], [5.5, 4.5], 
		[5, 6], [5, 7], [5.0, 9.0], 
		[5, 11], [5.0, 12.0], [5, 13], 
		[5.0, 28.5], [5, 44], [5, 45], 
		[6, 45], [10.5, 45.0], [15, 45], 
		[16, 45], [16, 44], [16.0, 38.5], 
		[16, 33], [16, 33], [16.5, 32.5], 
		[17, 32], [18, 32], [25.0, 32.0], 
		 ]);
}

module Outage_contour00x36_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([16.5, 32.5], [17, 32], [18, 32],steps,10);
}
}

module Outage_contour00x36_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([32, 32], [33, 32], [34.5, 31.5],steps,10);
	BezConic([34.5, 31.5], [36, 31], [37.0, 30.0],steps,10);
	BezConic([37.0, 30.0], [38, 29], [38.5, 27.5],steps,10);
	BezConic([38.5, 27.5], [39, 26], [39, 24],steps,10);
	BezConic([39, 7], [39, 6], [38.5, 4.5],steps,10);
	BezConic([38.5, 4.5], [38, 3], [37.0, 2.0],steps,10);
	BezConic([37.0, 2.0], [36, 1], [34.5, 0.5],steps,10);
	BezConic([34.5, 0.5], [33, 0], [32, 0],steps,10);
	BezConic([13, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
	BezConic([16, 33], [16, 33], [16.5, 32.5],steps,10);
}
}

module Outage_contour00x36(steps=2) {
	difference() {
		union() {
			Outage_contour00x36_skeleton();
			Outage_contour00x36_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x36_subtractive_curves(steps);
	}
}

module Outage_contour10x36_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[28, 21], [22.0, 21.0], [16, 21], 
		[16.0, 15.5], [16, 10], [22.0, 10.0], 
		[28, 10],[28.0, 15.5], ]);
}

module Outage_contour10x36_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x36_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x36(steps=2) {
	difference() {
		union() {
			Outage_contour10x36_skeleton();
			Outage_contour10x36_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x36_additive_curves(steps);
	}
}

module Outage_chunk10x36(steps=2) {
	difference() {
		Outage_contour00x36(steps);
		scale([1,1,1.1]) Outage_contour10x36(steps);
	}
}

Outage_bbox0x36=[[5, 0], [39, 45]];

module Outage_letter0x36(detail=2) {
	Outage_chunk10x36(steps=detail);
} //end skeleton

module Outage_contour00x37_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[36, 45], [36, 45], [36.5, 44.5], 
		[37, 44], [37, 44], [37.0, 39.5], 
		[37, 35], [37, 35], [36.5, 34.0], 
		[36, 33], [36, 33], [34.5, 30.0], 
		[33, 27], [26.5, 15.0], [20, 3], 
		[19.5, 2.0], [19, 1], [19, 1], 
		[18.5, 0.5], [18, 0], [18, 0], 
		[12.5, 0.0], [7, 0], [6, 0], 
		[7, 1], [8.0, 3.0], [9, 5], 
		[16.5, 19.5], [24, 34], [22.0, 34.0], 
		[20, 34], [14.5, 34.0], [9, 34], 
		[6.5, 34.0], [4, 34], [4, 34], 
		[3.5, 34.5], [3, 35], [3, 36], 
		[3.0, 40.0], [3, 44], [3, 45], 
		[4, 45], [5.5, 45.0], [7, 45], 
		[13.5, 45.0], [20, 45], [28.0, 45.0], 
		[36, 45],[36.0, 45.0], ]);
}

module Outage_contour00x37_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([36.5, 44.5], [37, 44], [37, 44],steps,10);
	BezConic([36.5, 34.0], [36, 33], [36, 33],steps,10);
	BezConic([18.5, 0.5], [18, 0], [18, 0],steps,10);
	BezConic([4, 34], [4, 34], [3.5, 34.5],steps,10);
}
}

module Outage_contour00x37_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([36, 45], [36, 45], [36.5, 44.5],steps,10);
	BezConic([37, 35], [37, 35], [36.5, 34.0],steps,10);
	BezConic([19, 1], [19, 1], [18.5, 0.5],steps,10);
	BezConic([7, 0], [6, 0], [7, 1],steps,10);
	BezConic([3.5, 34.5], [3, 35], [3, 36],steps,10);
	BezConic([3, 44], [3, 45], [4, 45],steps,10);
}
}

module Outage_contour00x37(steps=2) {
	difference() {
		union() {
			Outage_contour00x37_skeleton();
			Outage_contour00x37_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x37_subtractive_curves(steps);
	}
}

module Outage_chunk10x37(steps=2) {
	difference() {
		Outage_contour00x37(steps);
		
	}
}

Outage_bbox0x37=[[3, 0], [37, 45]];

module Outage_letter0x37(detail=2) {
	Outage_chunk10x37(steps=detail);
} //end skeleton

module Outage_contour00x38_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[36, 24], [36, 24], [35.5, 23.5], 
		[35, 23], [35, 22], [35, 22], 
		[35.5, 21.5], [36, 21], [36, 21], 
		[36.5, 20.5], [37, 20], [37.5, 19.5], 
		[38, 19], [38.0, 18.5], [38, 18], 
		[39, 18], [39.0, 17.5], [39, 17], 
		[39, 16], [39.0, 13.0], [39, 10], 
		[39.0, 8.5], [39, 7], [39, 7], 
		[39.0, 7.0], [39, 7], [39, 6], 
		[39, 6], [39, 6], [39, 5], 
		[39, 5], [39, 5], [38, 4], 
		[38, 4], [38, 4], [38, 3], 
		[38, 3], [38, 3], [38.0, 3.0], 
		[38, 3], [38, 3], [38, 3], 
		[37, 3], [37, 3], [37, 2], 
		[37, 2], [37, 2], [37.0, 2.0], 
		[37, 2], [36, 2], [36, 2], 
		[36, 2], [36.0, 2.0], [36, 2], 
		[36, 1], [36, 1], [36.0, 1.0], 
		[36, 1], [36, 1], [36, 1], 
		[36, 1], [35, 1], [34.5, 0.5], 
		[34, 0], [33, 0], [33.0, 0.0], 
		[33, 0], [32, 0], [32.0, 0.0], 
		[32, 0], [32, 0], [22.0, 0.0], 
		[12, 0], [12, 0], [12, 0], 
		[10, 0], [9.0, 0.5], [8, 1], 
		[7.0, 2.0], [6, 3], [5.5, 4.5], 
		[5, 6], [5, 7], [5.0, 8.5], 
		[5, 10], [5.0, 13.0], [5, 16], 
		[5, 17], [5.0, 17.5], [5, 18], 
		[6, 18], [6.0, 18.5], [6, 19], 
		[6.5, 19.5], [7, 20], [7.0, 20.5], 
		[7, 21], [8, 21], [8.0, 21.5], 
		[8, 22], [8, 22], [9, 23], 
		[8.5, 23.5], [8, 24], [8, 24], 
		[7.5, 24.5], [7, 25], [6.5, 26.0], 
		[6, 27], [5, 27], [5.0, 27.5], 
		[5, 28], [5, 29], [5.0, 33.0], 
		[5, 37], [5, 39], [5.5, 40.5], 
		[6, 42], [7.0, 43.0], [8, 44], 
		[9.5, 44.5], [11, 45], [12, 45], 
		[15.5, 45.0], [19, 45], [20.5, 45.0], 
		[22, 45], [24.0, 45.0], [26, 45], 
		[29.0, 45.0], [32, 45], [33, 45], 
		[34.5, 44.5], [36, 44], [37.0, 43.0], 
		[38, 42], [38.5, 40.5], [39, 39], 
		[39, 37], [39.0, 33.0], [39, 29], 
		[39, 28], [39.0, 27.5], [39, 27], 
		[38, 27], [37.5, 26.0], [37, 25], 
		[36.5, 24.5], ]);
}

module Outage_contour00x38_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35.5, 23.5], [35, 23], [35, 22],steps,10);
	BezConic([35.5, 21.5], [36, 21], [36, 21],steps,10);
	BezConic([39.0, 17.5], [39, 17], [39, 16],steps,10);
	BezConic([39, 7], [39, 7], [39.0, 7.0],steps,10);
	BezConic([39, 6], [39, 6], [39, 6],steps,10);
	BezConic([39, 6], [39, 5], [39, 5],steps,10);
	BezConic([38, 4], [38, 4], [38, 4],steps,10);
	BezConic([38, 4], [38, 3], [38, 3],steps,10);
	BezConic([38, 3], [38, 3], [38.0, 3.0],steps,10);
	BezConic([38.0, 3.0], [38, 3], [38, 3],steps,10);
	BezConic([38, 3], [38, 3], [37, 3],steps,10);
	BezConic([37, 2], [37, 2], [37, 2],steps,10);
	BezConic([37, 2], [36, 2], [36, 2],steps,10);
	BezConic([36, 2], [36, 2], [36.0, 2.0],steps,10);
	BezConic([36, 1], [36, 1], [36.0, 1.0],steps,10);
	BezConic([36.0, 1.0], [36, 1], [36, 1],steps,10);
	BezConic([36, 1], [36, 1], [36, 1],steps,10);
	BezConic([36, 1], [35, 1], [34.5, 0.5],steps,10);
	BezConic([33, 0], [32, 0], [32.0, 0.0],steps,10);
	BezConic([32.0, 0.0], [32, 0], [32, 0],steps,10);
	BezConic([12, 0], [12, 0], [12, 0],steps,10);
	BezConic([5, 16], [5, 17], [5.0, 17.5],steps,10);
	BezConic([7, 21], [8, 21], [8.0, 21.5],steps,10);
	BezConic([8.0, 21.5], [8, 22], [8, 22],steps,10);
	BezConic([8, 22], [9, 23], [8.5, 23.5],steps,10);
	BezConic([8.5, 23.5], [8, 24], [8, 24],steps,10);
	BezConic([5.0, 27.5], [5, 28], [5, 29],steps,10);
	BezConic([39, 29], [39, 28], [39.0, 27.5],steps,10);
}
}

module Outage_contour00x38_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([36, 24], [36, 24], [35.5, 23.5],steps,10);
	BezConic([35, 22], [35, 22], [35.5, 21.5],steps,10);
	BezConic([38, 18], [39, 18], [39.0, 17.5],steps,10);
	BezConic([39.0, 7.0], [39, 7], [39, 6],steps,10);
	BezConic([39, 5], [39, 5], [38, 4],steps,10);
	BezConic([37, 3], [37, 3], [37, 2],steps,10);
	BezConic([36.0, 2.0], [36, 2], [36, 1],steps,10);
	BezConic([34.5, 0.5], [34, 0], [33, 0],steps,10);
	BezConic([12, 0], [10, 0], [9.0, 0.5],steps,10);
	BezConic([9.0, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5.0, 17.5], [5, 18], [6, 18],steps,10);
	BezConic([6, 27], [5, 27], [5.0, 27.5],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [12, 45],steps,10);
	BezConic([32, 45], [33, 45], [34.5, 44.5],steps,10);
	BezConic([34.5, 44.5], [36, 44], [37.0, 43.0],steps,10);
	BezConic([37.0, 43.0], [38, 42], [38.5, 40.5],steps,10);
	BezConic([38.5, 40.5], [39, 39], [39, 37],steps,10);
	BezConic([39.0, 27.5], [39, 27], [38, 27],steps,10);
}
}

module Outage_contour00x38(steps=2) {
	difference() {
		union() {
			Outage_contour00x38_skeleton();
			Outage_contour00x38_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x38_additive_curves(steps);
	}
}

module Outage_contour10x38_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[28, 19], [21.5, 19.0], [15, 19], 
		[15.0, 18.5], [15, 18], [15.0, 14.0], 
		[15, 10], [15.0, 10.0], [15, 10], 
		[21.5, 10.0], [28, 10], [28.0, 10.0], 
		[28, 10], [28.0, 14.0], [28, 18], 
		[28.0, 18.5], ]);
}

module Outage_contour10x38_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x38_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x38(steps=2) {
	difference() {
		union() {
			Outage_contour10x38_skeleton();
			Outage_contour10x38_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x38_additive_curves(steps);
	}
}

module Outage_contour20x38_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[28, 35], [21.5, 35.0], [15, 35], 
		[15.0, 34.0], [15, 33], [15.0, 30.5], 
		[15, 28], [15.0, 27.5], [15, 27], 
		[16.0, 27.0], [17, 27], [19.5, 27.0], 
		[22, 27], [24.5, 27.0], [27, 27], 
		[27.5, 27.0], [28, 27], [28.0, 27.5], 
		[28, 28], [28.0, 30.5], [28, 33], 
		[28.0, 34.0], ]);
}

module Outage_contour20x38_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour20x38_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour20x38(steps=2) {
	difference() {
		union() {
			Outage_contour20x38_skeleton();
			Outage_contour20x38_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour20x38_additive_curves(steps);
	}
}

module Outage_chunk00x38(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x38(steps);
	scale([1,1,1.1]) Outage_contour10x38(steps);
	scale([1,1,1.1]) Outage_contour20x38(steps);
	}
}

Outage_bbox0x38=[[5, 0], [39, 45]];

module Outage_letter0x38(detail=2) {
	Outage_chunk00x38(steps=detail);
} //end skeleton

module Outage_contour00x39_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[29, 45], [31, 45], [32.0, 44.5], 
		[33, 44], [34.0, 43.0], [35, 42], 
		[36.0, 40.5], [37, 39], [37, 37], 
		[37.0, 35.5], [37, 34], [37.0, 33.0], 
		[37, 32], [37.0, 16.5], [37, 1], 
		[37, 1], [36.5, 0.5], [36, 0], 
		[35, 0], [30.5, 0.0], [26, 0], 
		[26, 0], [25.5, 0.5], [25, 1], 
		[25, 1], [25.0, 6.5], [25, 12], 
		[25, 12], [25.0, 12.5], [25, 13], 
		[24, 13], [17.0, 13.0], [10, 13], 
		[8, 13], [7.0, 13.5], [6, 14], 
		[4.5, 15.0], [3, 16], [2.5, 17.5], 
		[2, 19], [2, 20], [2.0, 28.5], 
		[2, 37], [2, 39], [2.5, 40.5], 
		[3, 42], [4.5, 43.0], [6, 44], 
		[7.0, 44.5], [8, 45], [10, 45], 
		[16.5, 45.0], [23, 45], [26.0, 45.0], 
		 ]);
}

module Outage_contour00x39_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([26, 0], [26, 0], [25.5, 0.5],steps,10);
	BezConic([25.5, 0.5], [25, 1], [25, 1],steps,10);
	BezConic([25, 12], [25, 12], [25.0, 12.5],steps,10);
	BezConic([25.0, 12.5], [25, 13], [24, 13],steps,10);
}
}

module Outage_contour00x39_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([29, 45], [31, 45], [32.0, 44.5],steps,10);
	BezConic([32.0, 44.5], [33, 44], [34.0, 43.0],steps,10);
	BezConic([34.0, 43.0], [35, 42], [36.0, 40.5],steps,10);
	BezConic([36.0, 40.5], [37, 39], [37, 37],steps,10);
	BezConic([37, 1], [37, 1], [36.5, 0.5],steps,10);
	BezConic([36.5, 0.5], [36, 0], [35, 0],steps,10);
	BezConic([10, 13], [8, 13], [7.0, 13.5],steps,10);
	BezConic([7.0, 13.5], [6, 14], [4.5, 15.0],steps,10);
	BezConic([4.5, 15.0], [3, 16], [2.5, 17.5],steps,10);
	BezConic([2.5, 17.5], [2, 19], [2, 20],steps,10);
	BezConic([2, 37], [2, 39], [2.5, 40.5],steps,10);
	BezConic([2.5, 40.5], [3, 42], [4.5, 43.0],steps,10);
	BezConic([4.5, 43.0], [6, 44], [7.0, 44.5],steps,10);
	BezConic([7.0, 44.5], [8, 45], [10, 45],steps,10);
}
}

module Outage_contour00x39(steps=2) {
	difference() {
		union() {
			Outage_contour00x39_skeleton();
			Outage_contour00x39_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x39_subtractive_curves(steps);
	}
}

module Outage_contour10x39_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[26, 35], [19.5, 35.0], [13, 35], 
		[13.0, 29.0], [13, 23], [19.5, 23.0], 
		[26, 23],[26.0, 29.0], ]);
}

module Outage_contour10x39_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x39_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x39(steps=2) {
	difference() {
		union() {
			Outage_contour10x39_skeleton();
			Outage_contour10x39_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x39_additive_curves(steps);
	}
}

module Outage_chunk10x39(steps=2) {
	difference() {
		Outage_contour00x39(steps);
		scale([1,1,1.1]) Outage_contour10x39(steps);
	}
}

Outage_bbox0x39=[[2, 0], [37, 45]];

module Outage_letter0x39(detail=2) {
	Outage_chunk10x39(steps=detail);
} //end skeleton

module Outage_contour00x3a_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[15, 11], [16, 11], [16, 10], 
		[16.0, 5.5], [16, 1], [16, 0], 
		[15, 0], [10.5, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 5.5], 
		[5, 10], [5, 11], [6, 11], 
		[10.5, 11.0], ]);
}

module Outage_contour00x3a_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour00x3a_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([15, 11], [16, 11], [16, 10],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 10], [5, 11], [6, 11],steps,10);
}
}

module Outage_contour00x3a(steps=2) {
	difference() {
		union() {
			Outage_contour00x3a_skeleton();
			Outage_contour00x3a_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x3a_subtractive_curves(steps);
	}
}

module Outage_contour10x3a_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[15, 30], [16, 30], [16.0, 29.5], 
		[16, 29], [16, 29], [16.0, 24.5], 
		[16, 20], [16, 19], [16.0, 19.0], 
		[16, 19], [15, 19], [10.5, 19.0], 
		[6, 19], [6, 19], [5.5, 19.0], 
		[5, 19], [5, 20], [5.0, 24.5], 
		[5, 29], [5, 29], [5.5, 29.5], 
		[6, 30], [6, 30], [10.5, 30.0], 
		 ]);
}

module Outage_contour10x3a_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([16.0, 29.5], [16, 29], [16, 29],steps,10);
	BezConic([16, 20], [16, 19], [16.0, 19.0],steps,10);
	BezConic([16.0, 19.0], [16, 19], [15, 19],steps,10);
	BezConic([6, 19], [6, 19], [5.5, 19.0],steps,10);
	BezConic([5, 29], [5, 29], [5.5, 29.5],steps,10);
	BezConic([5.5, 29.5], [6, 30], [6, 30],steps,10);
}
}

module Outage_contour10x3a_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([15, 30], [16, 30], [16.0, 29.5],steps,10);
	BezConic([5.5, 19.0], [5, 19], [5, 20],steps,10);
}
}

module Outage_contour10x3a(steps=2) {
	difference() {
		union() {
			Outage_contour10x3a_skeleton();
			Outage_contour10x3a_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x3a_subtractive_curves(steps);
	}
}

module Outage_chunk10x3a(steps=2) {
	difference() {
		Outage_contour00x3a(steps);
		
	}
}

module Outage_chunk20x3a(steps=2) {
	difference() {
		Outage_contour10x3a(steps);
		
	}
}

Outage_bbox0x3a=[[5, 0], [16, 30]];

module Outage_letter0x3a(detail=2) {
	Outage_chunk10x3a(steps=detail);
	Outage_chunk20x3a(steps=detail);
} //end skeleton

module Outage_contour00x3b_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[14, 30], [15, 30], [15.0, 29.5], 
		[15, 29], [15, 29], [15.0, 24.5], 
		[15, 20], [15, 19], [15.0, 19.0], 
		[15, 19], [14, 19], [9.5, 19.0], 
		[5, 19], [5, 19], [4.5, 19.0], 
		[4, 19], [4, 20], [4.0, 24.5], 
		[4, 29], [4, 29], [4.5, 29.5], 
		[5, 30], [5, 30], [9.5, 30.0], 
		 ]);
}

module Outage_contour00x3b_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([15.0, 29.5], [15, 29], [15, 29],steps,10);
	BezConic([15, 20], [15, 19], [15.0, 19.0],steps,10);
	BezConic([15.0, 19.0], [15, 19], [14, 19],steps,10);
	BezConic([5, 19], [5, 19], [4.5, 19.0],steps,10);
	BezConic([4, 29], [4, 29], [4.5, 29.5],steps,10);
	BezConic([4.5, 29.5], [5, 30], [5, 30],steps,10);
}
}

module Outage_contour00x3b_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([14, 30], [15, 30], [15.0, 29.5],steps,10);
	BezConic([4.5, 19.0], [4, 19], [4, 20],steps,10);
}
}

module Outage_contour00x3b(steps=2) {
	difference() {
		union() {
			Outage_contour00x3b_skeleton();
			Outage_contour00x3b_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x3b_subtractive_curves(steps);
	}
}

module Outage_contour10x3b_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[14, 11], [15, 11], [15, 10], 
		[15.0, 6.5], [15, 3], [15.0, 2.0], 
		[15, 1], [15, 1], [15.0, 0.0], 
		[15, -1], [15, -1], [13.5, -3.0], 
		[12, -5], [12, -5], [11.5, -5.5], 
		[11, -6], [10, -6], [8.0, -6.0], 
		[6, -6], [6, -6], [5.5, -5.5], 
		[5, -5], [6, -5], [7.0, -3.0], 
		[8, -1], [8, -1], [8.0, -0.5], 
		[8, 0], [8, 0], [6.5, 0.0], 
		[5, 0], [4, 0], [4, 1], 
		[4.0, 5.5], [4, 10], [4, 11], 
		[5, 11],[9.5, 11.0], ]);
}

module Outage_contour10x3b_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([15.0, 0.0], [15, -1], [15, -1],steps,10);
	BezConic([6, -6], [6, -6], [5.5, -5.5],steps,10);
	BezConic([8, -1], [8, -1], [8.0, -0.5],steps,10);
	BezConic([8.0, -0.5], [8, 0], [8, 0],steps,10);
}
}

module Outage_contour10x3b_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([14, 11], [15, 11], [15, 10],steps,10);
	BezConic([15, 1], [15, 1], [15.0, 0.0],steps,10);
	BezConic([12, -5], [12, -5], [11.5, -5.5],steps,10);
	BezConic([11.5, -5.5], [11, -6], [10, -6],steps,10);
	BezConic([5.5, -5.5], [5, -5], [6, -5],steps,10);
	BezConic([5, 0], [4, 0], [4, 1],steps,10);
	BezConic([4, 10], [4, 11], [5, 11],steps,10);
}
}

module Outage_contour10x3b(steps=2) {
	difference() {
		union() {
			Outage_contour10x3b_skeleton();
			Outage_contour10x3b_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x3b_subtractive_curves(steps);
	}
}

module Outage_chunk10x3b(steps=2) {
	difference() {
		Outage_contour00x3b(steps);
		
	}
}

module Outage_chunk20x3b(steps=2) {
	difference() {
		Outage_contour10x3b(steps);
		
	}
}

Outage_bbox0x3b=[[4, -6], [15, 30]];

module Outage_letter0x3b(detail=2) {
	Outage_chunk10x3b(steps=detail);
	Outage_chunk20x3b(steps=detail);
} //end skeleton

module Outage_contour00x3c_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[35, 32], [35, 31], [35.0, 30.5], 
		[35, 30], [34, 30], [21.5, 25.0], 
		[9, 20], [21.5, 15.0], [34, 10], 
		[35, 10], [35.0, 9.5], [35, 9], 
		[35, 8], [35.0, 4.5], [35, 1], 
		[35, 0], [34, 0], [18.0, 7.0], 
		[2, 14], [1, 14], [1.0, 14.5], 
		[1, 15], [1, 16], [1.0, 16.5], 
		[1, 17], [1.0, 20.0], [1, 23], 
		[1.0, 23.5], [1, 24], [1, 25], 
		[1.0, 25.5], [1, 26], [2, 26], 
		[18.0, 33.0], [34, 40], [35, 40], 
		[35, 39], [35.0, 35.5], [35, 32], 
		[35.0, 32.0], ]);
}

module Outage_contour00x3c_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35, 32], [35, 31], [35.0, 30.5],steps,10);
	BezConic([35.0, 9.5], [35, 9], [35, 8],steps,10);
	BezConic([1.0, 14.5], [1, 15], [1, 16],steps,10);
	BezConic([1, 24], [1, 25], [1.0, 25.5],steps,10);
}
}

module Outage_contour00x3c_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35.0, 30.5], [35, 30], [34, 30],steps,10);
	BezConic([34, 10], [35, 10], [35.0, 9.5],steps,10);
	BezConic([35, 1], [35, 0], [34, 0],steps,10);
	BezConic([2, 14], [1, 14], [1.0, 14.5],steps,10);
	BezConic([1.0, 25.5], [1, 26], [2, 26],steps,10);
	BezConic([34, 40], [35, 40], [35, 39],steps,10);
}
}

module Outage_contour00x3c(steps=2) {
	difference() {
		union() {
			Outage_contour00x3c_skeleton();
			Outage_contour00x3c_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x3c_subtractive_curves(steps);
	}
}

module Outage_chunk10x3c(steps=2) {
	difference() {
		Outage_contour00x3c(steps);
		
	}
}

Outage_bbox0x3c=[[1, 0], [35, 40]];

module Outage_letter0x3c(detail=2) {
	Outage_chunk10x3c(steps=detail);
} //end skeleton

module Outage_contour00x3d_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[39, 8], [39, 8], [38.5, 7.5], 
		[38, 7], [38, 7], [22.0, 7.0], 
		[6, 7], [6, 7], [5.5, 7.5], 
		[5, 8], [5, 8], [5.0, 12.0], 
		[5, 16], [5, 17], [6, 17], 
		[22.0, 17.0], [38, 17], [38, 17], 
		[38.5, 16.5], [39, 16], [39, 16], 
		[39.0, 12.0], ]);
}

module Outage_contour00x3d_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([38.5, 7.5], [38, 7], [38, 7],steps,10);
	BezConic([6, 7], [6, 7], [5.5, 7.5],steps,10);
	BezConic([5.5, 7.5], [5, 8], [5, 8],steps,10);
	BezConic([38.5, 16.5], [39, 16], [39, 16],steps,10);
}
}

module Outage_contour00x3d_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39, 8], [39, 8], [38.5, 7.5],steps,10);
	BezConic([5, 16], [5, 17], [6, 17],steps,10);
	BezConic([38, 17], [38, 17], [38.5, 16.5],steps,10);
}
}

module Outage_contour00x3d(steps=2) {
	difference() {
		union() {
			Outage_contour00x3d_skeleton();
			Outage_contour00x3d_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x3d_additive_curves(steps);
	}
}

module Outage_contour10x3d_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[39, 25], [39, 24], [38.5, 23.5], 
		[38, 23], [38, 23], [22.0, 23.0], 
		[6, 23], [5, 23], [5, 25], 
		[5.0, 28.5], [5, 32], [5, 33], 
		[5.5, 33.5], [6, 34], [6, 34], 
		[22.0, 34.0], [38, 34], [38, 34], 
		[38.5, 33.5], [39, 33], [39, 32], 
		[39.0, 28.5], ]);
}

module Outage_contour10x3d_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([38.5, 23.5], [38, 23], [38, 23],steps,10);
	BezConic([5.5, 33.5], [6, 34], [6, 34],steps,10);
}
}

module Outage_contour10x3d_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39, 25], [39, 24], [38.5, 23.5],steps,10);
	BezConic([6, 23], [5, 23], [5, 25],steps,10);
	BezConic([5, 32], [5, 33], [5.5, 33.5],steps,10);
	BezConic([38, 34], [38, 34], [38.5, 33.5],steps,10);
	BezConic([38.5, 33.5], [39, 33], [39, 32],steps,10);
}
}

module Outage_contour10x3d(steps=2) {
	difference() {
		union() {
			Outage_contour10x3d_skeleton();
			Outage_contour10x3d_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x3d_subtractive_curves(steps);
	}
}

module Outage_chunk00x3d(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x3d(steps);
	}
}

module Outage_chunk10x3d(steps=2) {
	difference() {
		Outage_contour10x3d(steps);
		
	}
}

Outage_bbox0x3d=[[5, 7], [39, 34]];

module Outage_letter0x3d(detail=2) {
	Outage_chunk00x3d(steps=detail);
	Outage_chunk10x3d(steps=detail);
} //end skeleton

module Outage_contour00x3e_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[39, 26], [40, 26], [40, 24], 
		[40.0, 23.5], [40, 23], [40.0, 20.0], 
		[40, 17], [40.0, 16.5], [40, 16], 
		[40, 14], [39, 14], [22.5, 7.0], 
		[6, 0], [6, 0], [5.5, 0.5], 
		[5, 1], [5, 1], [5.0, 4.5], 
		[5, 8], [5, 9], [5.5, 9.5], 
		[6, 10], [6, 10], [18.5, 15.0], 
		[31, 20], [18.5, 25.0], [6, 30], 
		[6, 30], [5.5, 30.5], [5, 31], 
		[5, 32], [5.0, 35.5], [5, 39], 
		[5, 39], [5.5, 39.5], [6, 40], 
		[6, 40], [22.5, 33.0], [39, 26], 
		[39.0, 26.0], ]);
}

module Outage_contour00x3e_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([6, 0], [6, 0], [5.5, 0.5],steps,10);
	BezConic([5.5, 0.5], [5, 1], [5, 1],steps,10);
	BezConic([5.5, 9.5], [6, 10], [6, 10],steps,10);
	BezConic([6, 30], [6, 30], [5.5, 30.5],steps,10);
	BezConic([5, 39], [5, 39], [5.5, 39.5],steps,10);
	BezConic([5.5, 39.5], [6, 40], [6, 40],steps,10);
}
}

module Outage_contour00x3e_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39, 26], [40, 26], [40, 24],steps,10);
	BezConic([40, 16], [40, 14], [39, 14],steps,10);
	BezConic([5, 8], [5, 9], [5.5, 9.5],steps,10);
	BezConic([5.5, 30.5], [5, 31], [5, 32],steps,10);
}
}

module Outage_contour00x3e(steps=2) {
	difference() {
		union() {
			Outage_contour00x3e_skeleton();
			Outage_contour00x3e_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x3e_additive_curves(steps);
	}
}

module Outage_chunk00x3e(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x3e(steps);
	}
}

Outage_bbox0x3e=[[5, 0], [40, 40]];

module Outage_letter0x3e(detail=2) {
	Outage_chunk00x3e(steps=detail);
} //end skeleton

module Outage_contour00x3f_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[18, 1], [18, 1], [18.0, 0.5], 
		[18, 0], [17, 0], [12.5, 0.0], 
		[8, 0], [8, 0], [7.5, 0.5], 
		[7, 1], [7, 1], [7.0, 5.5], 
		[7, 10], [7, 11], [7.5, 11.0], 
		[8, 11], [8, 11], [12.5, 11.0], 
		[17, 11], [18, 11], [18.0, 11.0], 
		[18, 11], [18, 10], [18.0, 5.5], 
		 ]);
}

module Outage_contour00x3f_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([8, 0], [8, 0], [7.5, 0.5],steps,10);
	BezConic([7.5, 0.5], [7, 1], [7, 1],steps,10);
	BezConic([7.5, 11.0], [8, 11], [8, 11],steps,10);
	BezConic([17, 11], [18, 11], [18.0, 11.0],steps,10);
}
}

module Outage_contour00x3f_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([18, 1], [18, 1], [18.0, 0.5],steps,10);
	BezConic([18.0, 0.5], [18, 0], [17, 0],steps,10);
	BezConic([7, 10], [7, 11], [7.5, 11.0],steps,10);
	BezConic([18.0, 11.0], [18, 11], [18, 10],steps,10);
}
}

module Outage_contour00x3f(steps=2) {
	difference() {
		union() {
			Outage_contour00x3f_skeleton();
			Outage_contour00x3f_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x3f_subtractive_curves(steps);
	}
}

module Outage_contour10x3f_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[24, 45], [26, 45], [27.0, 44.5], 
		[28, 44], [29.0, 43.0], [30, 42], 
		[31.0, 40.5], [32, 39], [32, 37], 
		[32.0, 26.5], [32, 16], [32, 15], 
		[31.5, 14.5], [31, 14], [30, 14], 
		[19.0, 14.0], [8, 14], [8, 14], 
		[7.5, 14.5], [7, 15], [7, 16], 
		[7.0, 19.5], [7, 23], [7, 24], 
		[7.5, 24.0], [8, 24], [8, 24], 
		[13.5, 24.0], [19, 24], [20, 24], 
		[20, 26], [20.0, 29.5], [20, 33], 
		[20, 33], [20.0, 33.5], [20, 34], 
		[19, 34], [12.0, 34.0], [5, 34], 
		[5, 34], [4.5, 34.5], [4, 35], 
		[4, 35], [4.0, 39.5], [4, 44], 
		[4, 45], [5, 45], [14.5, 45.0], 
		 ]);
}

module Outage_contour10x3f_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([8, 14], [8, 14], [7.5, 14.5],steps,10);
	BezConic([7.5, 24.0], [8, 24], [8, 24],steps,10);
	BezConic([19, 24], [20, 24], [20, 26],steps,10);
	BezConic([20, 33], [20, 33], [20.0, 33.5],steps,10);
	BezConic([20.0, 33.5], [20, 34], [19, 34],steps,10);
	BezConic([5, 34], [5, 34], [4.5, 34.5],steps,10);
	BezConic([4.5, 34.5], [4, 35], [4, 35],steps,10);
}
}

module Outage_contour10x3f_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([24, 45], [26, 45], [27.0, 44.5],steps,10);
	BezConic([27.0, 44.5], [28, 44], [29.0, 43.0],steps,10);
	BezConic([29.0, 43.0], [30, 42], [31.0, 40.5],steps,10);
	BezConic([31.0, 40.5], [32, 39], [32, 37],steps,10);
	BezConic([32, 16], [32, 15], [31.5, 14.5],steps,10);
	BezConic([31.5, 14.5], [31, 14], [30, 14],steps,10);
	BezConic([7.5, 14.5], [7, 15], [7, 16],steps,10);
	BezConic([7, 23], [7, 24], [7.5, 24.0],steps,10);
	BezConic([4, 44], [4, 45], [5, 45],steps,10);
}
}

module Outage_contour10x3f(steps=2) {
	difference() {
		union() {
			Outage_contour10x3f_skeleton();
			Outage_contour10x3f_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x3f_additive_curves(steps);
	}
}

module Outage_chunk10x3f(steps=2) {
	difference() {
		Outage_contour00x3f(steps);
		scale([1,1,1.1]) Outage_contour10x3f(steps);
	}
}

Outage_bbox0x3f=[[4, 0], [32, 45]];

module Outage_letter0x3f(detail=2) {
	Outage_chunk10x3f(steps=detail);
} //end skeleton

module Outage_contour00x40_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[35, 45], [37, 45], [38.0, 44.0], 
		[39, 43], [40.0, 42.0], [41, 41], 
		[42.0, 40.0], [43, 39], [43, 37], 
		[43.0, 29.0], [43, 21], [43, 21], 
		[42.5, 20.5], [42, 20], [41, 20], 
		[33.5, 20.0], [26, 20], [25, 20], 
		[25, 21], [25.0, 27.0], [25, 33], 
		[25, 33], [25.0, 33.5], [25, 34], 
		[24, 34], [20.5, 34.0], [17, 34], 
		[17, 34], [16.5, 33.5], [16, 33], 
		[16, 33], [16.0, 22.5], [16, 12], 
		[16, 11], [16.5, 11.0], [17, 11], 
		[17, 11], [29.0, 11.0], [41, 11], 
		[42, 11], [42.5, 10.5], [43, 10], 
		[43, 10], [43.0, 5.5], [43, 1], 
		[43, 1], [42.5, 0.5], [42, 0], 
		[41, 0], [26.5, 0.0], [12, 0], 
		[11, 0], [9.5, 0.5], [8, 1], 
		[7.0, 2.0], [6, 3], [5.5, 4.5], 
		[5, 6], [5, 7], [5.0, 8.0], 
		[5, 9], [5.0, 22.5], [5, 36], 
		[5.0, 36.5], [5, 37], [5, 39], 
		[5.5, 40.0], [6, 41], [7.0, 42.0], 
		[8, 43], [9.5, 44.0], [11, 45], 
		[12, 45], [23.5, 45.0], [35, 45], 
		[35.0, 45.0], ]);
}

module Outage_contour00x40_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([38.0, 44.0], [39, 43], [40.0, 42.0],steps,10);
	BezConic([40.0, 42.0], [41, 41], [42.0, 40.0],steps,10);
	BezConic([25, 33], [25, 33], [25.0, 33.5],steps,10);
	BezConic([25.0, 33.5], [25, 34], [24, 34],steps,10);
	BezConic([16.5, 33.5], [16, 33], [16, 33],steps,10);
	BezConic([16, 12], [16, 11], [16.5, 11.0],steps,10);
	BezConic([16.5, 11.0], [17, 11], [17, 11],steps,10);
	BezConic([42.5, 10.5], [43, 10], [43, 10],steps,10);
}
}

module Outage_contour00x40_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35, 45], [37, 45], [38.0, 44.0],steps,10);
	BezConic([42.0, 40.0], [43, 39], [43, 37],steps,10);
	BezConic([43, 21], [43, 21], [42.5, 20.5],steps,10);
	BezConic([42.5, 20.5], [42, 20], [41, 20],steps,10);
	BezConic([26, 20], [25, 20], [25, 21],steps,10);
	BezConic([17, 34], [17, 34], [16.5, 33.5],steps,10);
	BezConic([41, 11], [42, 11], [42.5, 10.5],steps,10);
	BezConic([43, 1], [43, 1], [42.5, 0.5],steps,10);
	BezConic([42.5, 0.5], [42, 0], [41, 0],steps,10);
	BezConic([12, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.0],steps,10);
	BezConic([5.5, 40.0], [6, 41], [7.0, 42.0],steps,10);
	BezConic([7.0, 42.0], [8, 43], [9.5, 44.0],steps,10);
	BezConic([9.5, 44.0], [11, 45], [12, 45],steps,10);
}
}

module Outage_contour00x40(steps=2) {
	difference() {
		union() {
			Outage_contour00x40_skeleton();
			Outage_contour00x40_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x40_subtractive_curves(steps);
	}
}

module Outage_chunk10x40(steps=2) {
	difference() {
		Outage_contour00x40(steps);
		
	}
}

Outage_bbox0x40=[[5, 0], [43, 45]];

module Outage_letter0x40(detail=2) {
	Outage_chunk10x40(steps=detail);
} //end skeleton

module Outage_contour00x41_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[35, 45], [37, 45], [38.0, 44.5], 
		[39, 44], [40.0, 43.0], [41, 42], 
		[42.0, 40.5], [43, 39], [43, 37], 
		[43.0, 19.0], [43, 1], [43, 1], 
		[42.5, 0.5], [42, 0], [41, 0], 
		[37.0, 0.0], [33, 0], [32, 0], 
		[31.5, 0.5], [31, 1], [31, 1], 
		[31.0, 7.0], [31, 13], [31, 13], 
		[31.0, 13.5], [31, 14], [30, 14], 
		[24.0, 14.0], [18, 14], [17, 14], 
		[16.5, 13.5], [16, 13], [16, 13], 
		[16.0, 7.0], [16, 1], [16, 0], 
		[15, 0], [10.5, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 19.0], 
		[5, 37], [5, 39], [5.5, 40.5], 
		[6, 42], [7.0, 43.0], [8, 44], 
		[9.5, 44.5], [11, 45], [13, 45], 
		[24.0, 45.0], ]);
}

module Outage_contour00x41_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([31.5, 0.5], [31, 1], [31, 1],steps,10);
	BezConic([31, 13], [31, 13], [31.0, 13.5],steps,10);
	BezConic([31.0, 13.5], [31, 14], [30, 14],steps,10);
	BezConic([18, 14], [17, 14], [16.5, 13.5],steps,10);
	BezConic([16.5, 13.5], [16, 13], [16, 13],steps,10);
}
}

module Outage_contour00x41_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35, 45], [37, 45], [38.0, 44.5],steps,10);
	BezConic([38.0, 44.5], [39, 44], [40.0, 43.0],steps,10);
	BezConic([40.0, 43.0], [41, 42], [42.0, 40.5],steps,10);
	BezConic([42.0, 40.5], [43, 39], [43, 37],steps,10);
	BezConic([43, 1], [43, 1], [42.5, 0.5],steps,10);
	BezConic([42.5, 0.5], [42, 0], [41, 0],steps,10);
	BezConic([33, 0], [32, 0], [31.5, 0.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [13, 45],steps,10);
}
}

module Outage_contour00x41(steps=2) {
	difference() {
		union() {
			Outage_contour00x41_skeleton();
			Outage_contour00x41_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x41_subtractive_curves(steps);
	}
}

module Outage_contour10x41_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[31, 23], [31.0, 29.0], [31, 35], 
		[23.5, 35.0], [16, 35], [16.0, 29.0], 
		[16, 23],[23.5, 23.0], ]);
}

module Outage_contour10x41_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x41_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x41(steps=2) {
	difference() {
		union() {
			Outage_contour10x41_skeleton();
			Outage_contour10x41_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x41_additive_curves(steps);
	}
}

module Outage_chunk10x41(steps=2) {
	difference() {
		Outage_contour00x41(steps);
		scale([1,1,1.1]) Outage_contour10x41(steps);
	}
}

Outage_bbox0x41=[[5, 0], [43, 45]];

module Outage_letter0x41(detail=2) {
	Outage_chunk10x41(steps=detail);
} //end skeleton

module Outage_contour00x42_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[39, 23], [39, 23], [39.0, 22.5], 
		[39, 22], [39, 22], [40.5, 20.0], 
		[42, 18], [42, 18], [42.5, 17.5], 
		[43, 17], [43, 16], [43.0, 11.5], 
		[43, 7], [43, 6], [42.5, 4.5], 
		[42, 3], [41.0, 2.0], [40, 1], 
		[38.5, 0.5], [37, 0], [35, 0], 
		[20.5, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 22.5], [5, 44], 
		[5, 45], [6, 45], [20.5, 45.0], 
		[35, 45], [37, 45], [38.5, 44.5], 
		[40, 44], [41.0, 43.0], [42, 42], 
		[42.5, 40.5], [43, 39], [43, 37], 
		[43.0, 33.0], [43, 29], [43, 28], 
		[42.5, 27.5], [42, 27], [42, 27], 
		[40.5, 25.0], ]);
}

module Outage_contour00x42_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39.0, 22.5], [39, 22], [39, 22],steps,10);
	BezConic([42.5, 27.5], [42, 27], [42, 27],steps,10);
}
}

module Outage_contour00x42_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39, 23], [39, 23], [39.0, 22.5],steps,10);
	BezConic([42, 18], [42, 18], [42.5, 17.5],steps,10);
	BezConic([42.5, 17.5], [43, 17], [43, 16],steps,10);
	BezConic([43, 7], [43, 6], [42.5, 4.5],steps,10);
	BezConic([42.5, 4.5], [42, 3], [41.0, 2.0],steps,10);
	BezConic([41.0, 2.0], [40, 1], [38.5, 0.5],steps,10);
	BezConic([38.5, 0.5], [37, 0], [35, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([35, 45], [37, 45], [38.5, 44.5],steps,10);
	BezConic([38.5, 44.5], [40, 44], [41.0, 43.0],steps,10);
	BezConic([41.0, 43.0], [42, 42], [42.5, 40.5],steps,10);
	BezConic([42.5, 40.5], [43, 39], [43, 37],steps,10);
	BezConic([43, 29], [43, 28], [42.5, 27.5],steps,10);
}
}

module Outage_contour00x42(steps=2) {
	difference() {
		union() {
			Outage_contour00x42_skeleton();
			Outage_contour00x42_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x42_subtractive_curves(steps);
	}
}

module Outage_contour10x42_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[33, 19], [24.0, 19.0], [15, 19], 
		[15.0, 14.5], [15, 10], [24.0, 10.0], 
		[33, 10],[33.0, 14.5], ]);
}

module Outage_contour10x42_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x42_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x42(steps=2) {
	difference() {
		union() {
			Outage_contour10x42_skeleton();
			Outage_contour10x42_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x42_additive_curves(steps);
	}
}

module Outage_contour20x42_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[33, 35], [24.0, 35.0], [15, 35], 
		[15.0, 31.0], [15, 27], [24.0, 27.0], 
		[33, 27],[33.0, 31.0], ]);
}

module Outage_contour20x42_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour20x42_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour20x42(steps=2) {
	difference() {
		union() {
			Outage_contour20x42_skeleton();
			Outage_contour20x42_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour20x42_additive_curves(steps);
	}
}

module Outage_chunk10x42(steps=2) {
	difference() {
		Outage_contour00x42(steps);
		scale([1,1,1.1]) Outage_contour10x42(steps);
	scale([1,1,1.1]) Outage_contour20x42(steps);
	}
}

Outage_bbox0x42=[[5, 0], [43, 45]];

module Outage_letter0x42(detail=2) {
	Outage_chunk10x42(steps=detail);
} //end skeleton

module Outage_contour00x43_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[17, 34], [17, 34], [16.5, 33.5], 
		[16, 33], [16, 33], [16.0, 22.5], 
		[16, 12], [16, 12], [16.5, 11.5], 
		[17, 11], [17, 11], [27.5, 11.0], 
		[38, 11], [38, 11], [38.5, 10.5], 
		[39, 10], [39, 10], [39.0, 5.5], 
		[39, 1], [39, 1], [38.5, 0.5], 
		[38, 0], [38, 0], [31.5, 0.0], 
		[25, 0], [19.5, 0.0], [14, 0], 
		[13.0, 0.0], [12, 0], [11, 0], 
		[9.5, 0.5], [8, 1], [7.0, 2.0], 
		[6, 3], [5.5, 4.5], [5, 6], 
		[5, 7], [5.0, 8.0], [5, 9], 
		[5.0, 11.0], [5, 13], [5.0, 20.5], 
		[5, 28], [5.0, 30.0], [5, 32], 
		[5.0, 34.5], [5, 37], [5, 39], 
		[5.5, 40.5], [6, 42], [7.0, 43.0], 
		[8, 44], [9.5, 44.5], [11, 45], 
		[12, 45], [13.0, 45.0], [14, 45], 
		[26.0, 45.0], [38, 45], [38, 45], 
		[38.5, 44.5], [39, 44], [39, 44], 
		[39.0, 39.5], [39, 35], [39, 35], 
		[38.5, 34.5], [38, 34], [38, 34], 
		[27.5, 34.0], [17, 34], [17.0, 34.0], 
		 ]);
}

module Outage_contour00x43_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([16.5, 33.5], [16, 33], [16, 33],steps,10);
	BezConic([16.5, 11.5], [17, 11], [17, 11],steps,10);
	BezConic([38.5, 10.5], [39, 10], [39, 10],steps,10);
	BezConic([38.5, 0.5], [38, 0], [38, 0],steps,10);
	BezConic([38.5, 44.5], [39, 44], [39, 44],steps,10);
	BezConic([38.5, 34.5], [38, 34], [38, 34],steps,10);
}
}

module Outage_contour00x43_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([17, 34], [17, 34], [16.5, 33.5],steps,10);
	BezConic([16, 12], [16, 12], [16.5, 11.5],steps,10);
	BezConic([38, 11], [38, 11], [38.5, 10.5],steps,10);
	BezConic([39, 1], [39, 1], [38.5, 0.5],steps,10);
	BezConic([12, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [12, 45],steps,10);
	BezConic([38, 45], [38, 45], [38.5, 44.5],steps,10);
	BezConic([39, 35], [39, 35], [38.5, 34.5],steps,10);
}
}

module Outage_contour00x43(steps=2) {
	difference() {
		union() {
			Outage_contour00x43_skeleton();
			Outage_contour00x43_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x43_subtractive_curves(steps);
	}
}

module Outage_chunk10x43(steps=2) {
	difference() {
		Outage_contour00x43(steps);
		
	}
}

Outage_bbox0x43=[[5, 0], [39, 45]];

module Outage_letter0x43(detail=2) {
	Outage_chunk10x43(steps=detail);
} //end skeleton

module Outage_contour00x44_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[35, 45], [37, 45], [38.5, 44.5], 
		[40, 44], [41.0, 43.0], [42, 42], 
		[42.5, 40.5], [43, 39], [43, 37], 
		[43.0, 22.0], [43, 7], [43, 6], 
		[42.5, 4.5], [42, 3], [41.0, 2.0], 
		[40, 1], [38.5, 0.5], [37, 0], 
		[35, 0], [20.5, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 22.5], 
		[5, 44], [5, 45], [6, 45], 
		[20.5, 45.0], ]);
}

module Outage_contour00x44_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour00x44_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35, 45], [37, 45], [38.5, 44.5],steps,10);
	BezConic([38.5, 44.5], [40, 44], [41.0, 43.0],steps,10);
	BezConic([41.0, 43.0], [42, 42], [42.5, 40.5],steps,10);
	BezConic([42.5, 40.5], [43, 39], [43, 37],steps,10);
	BezConic([43, 7], [43, 6], [42.5, 4.5],steps,10);
	BezConic([42.5, 4.5], [42, 3], [41.0, 2.0],steps,10);
	BezConic([41.0, 2.0], [40, 1], [38.5, 0.5],steps,10);
	BezConic([38.5, 0.5], [37, 0], [35, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
}
}

module Outage_contour00x44(steps=2) {
	difference() {
		union() {
			Outage_contour00x44_skeleton();
			Outage_contour00x44_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x44_subtractive_curves(steps);
	}
}

module Outage_contour10x44_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[16, 11], [23.5, 11.0], [31, 11], 
		[31.0, 22.5], [31, 34], [23.5, 34.0], 
		[16, 34],[16.0, 22.5], ]);
}

module Outage_contour10x44_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x44_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x44(steps=2) {
	difference() {
		union() {
			Outage_contour10x44_skeleton();
			Outage_contour10x44_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x44_additive_curves(steps);
	}
}

module Outage_chunk10x44(steps=2) {
	difference() {
		Outage_contour00x44(steps);
		scale([1,1,1.1]) Outage_contour10x44(steps);
	}
}

Outage_bbox0x44=[[5, 0], [43, 45]];

module Outage_letter0x44(detail=2) {
	Outage_chunk10x44(steps=detail);
} //end skeleton

module Outage_contour00x45_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[17, 34], [16, 34], [16, 34], 
		[16.0, 30.5], [16, 27], [16, 27], 
		[17, 27], [26.0, 27.0], [35, 27], 
		[35, 27], [35.5, 26.5], [36, 26], 
		[36, 26], [36.0, 22.5], [36, 19], 
		[36, 18], [35, 18], [26.0, 18.0], 
		[17, 18], [16, 18], [16, 18], 
		[16.0, 14.5], [16, 11], [16, 10], 
		[17, 10], [27.5, 10.0], [38, 10], 
		[38, 10], [38.5, 10.0], [39, 10], 
		[39, 9], [39.0, 5.0], [39, 1], 
		[39, 1], [38.5, 0.5], [38, 0], 
		[38, 0], [25.0, 0.0], [12, 0], 
		[11, 0], [9.5, 0.5], [8, 1], 
		[7.0, 2.0], [6, 3], [5.5, 4.5], 
		[5, 6], [5, 7], [5.0, 22.0], 
		[5, 37], [5, 39], [5.5, 40.5], 
		[6, 42], [7.0, 43.0], [8, 44], 
		[9.5, 44.5], [11, 45], [12, 45], 
		[25.0, 45.0], [38, 45], [38, 45], 
		[38.5, 44.5], [39, 44], [39, 44], 
		[39.0, 40.0], [39, 36], [39, 35], 
		[38.5, 34.5], [38, 34], [38, 34], 
		[27.5, 34.0], [17, 34], [17.0, 34.0], 
		 ]);
}

module Outage_contour00x45_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([17, 34], [16, 34], [16, 34],steps,10);
	BezConic([16, 27], [16, 27], [17, 27],steps,10);
	BezConic([35.5, 26.5], [36, 26], [36, 26],steps,10);
	BezConic([17, 18], [16, 18], [16, 18],steps,10);
	BezConic([16, 11], [16, 10], [17, 10],steps,10);
	BezConic([38, 10], [38, 10], [38.5, 10.0],steps,10);
	BezConic([38.5, 0.5], [38, 0], [38, 0],steps,10);
	BezConic([38.5, 44.5], [39, 44], [39, 44],steps,10);
	BezConic([38.5, 34.5], [38, 34], [38, 34],steps,10);
}
}

module Outage_contour00x45_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35, 27], [35, 27], [35.5, 26.5],steps,10);
	BezConic([36, 19], [36, 18], [35, 18],steps,10);
	BezConic([38.5, 10.0], [39, 10], [39, 9],steps,10);
	BezConic([39, 1], [39, 1], [38.5, 0.5],steps,10);
	BezConic([12, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [12, 45],steps,10);
	BezConic([38, 45], [38, 45], [38.5, 44.5],steps,10);
	BezConic([39, 36], [39, 35], [38.5, 34.5],steps,10);
}
}

module Outage_contour00x45(steps=2) {
	difference() {
		union() {
			Outage_contour00x45_skeleton();
			Outage_contour00x45_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x45_subtractive_curves(steps);
	}
}

module Outage_chunk10x45(steps=2) {
	difference() {
		Outage_contour00x45(steps);
		
	}
}

Outage_bbox0x45=[[5, 0], [39, 45]];

module Outage_letter0x45(detail=2) {
	Outage_chunk10x45(steps=detail);
} //end skeleton

module Outage_contour00x46_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[38, 45], [39, 45], [39.0, 44.5], 
		[39, 44], [39, 44], [39.0, 39.5], 
		[39, 35], [39, 35], [39.0, 34.5], 
		[39, 34], [38, 34], [27.5, 34.0], 
		[17, 34], [16, 34], [16, 34], 
		[16.0, 30.5], [16, 27], [16, 26], 
		[17, 26], [25.0, 26.0], [33, 26], 
		[33, 26], [33.5, 26.0], [34, 26], 
		[34, 25], [34.0, 21.0], [34, 17], 
		[34, 17], [33.5, 16.5], [33, 16], 
		[33, 16], [25.0, 16.0], [17, 16], 
		[16, 16], [16, 16], [16.0, 8.5], 
		[16, 1], [16, 0], [15, 0], 
		[10.5, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 22.5], [5, 44], 
		[5, 45], [6, 45], [22.0, 45.0], 
		[38, 45],[38.0, 45.0], ]);
}

module Outage_contour00x46_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39.0, 44.5], [39, 44], [39, 44],steps,10);
	BezConic([17, 34], [16, 34], [16, 34],steps,10);
	BezConic([16, 27], [16, 26], [17, 26],steps,10);
	BezConic([33, 26], [33, 26], [33.5, 26.0],steps,10);
	BezConic([33.5, 16.5], [33, 16], [33, 16],steps,10);
	BezConic([17, 16], [16, 16], [16, 16],steps,10);
}
}

module Outage_contour00x46_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([38, 45], [39, 45], [39.0, 44.5],steps,10);
	BezConic([39, 35], [39, 35], [39.0, 34.5],steps,10);
	BezConic([39.0, 34.5], [39, 34], [38, 34],steps,10);
	BezConic([33.5, 26.0], [34, 26], [34, 25],steps,10);
	BezConic([34, 17], [34, 17], [33.5, 16.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
}
}

module Outage_contour00x46(steps=2) {
	difference() {
		union() {
			Outage_contour00x46_skeleton();
			Outage_contour00x46_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x46_subtractive_curves(steps);
	}
}

module Outage_chunk10x46(steps=2) {
	difference() {
		Outage_contour00x46(steps);
		
	}
}

Outage_bbox0x46=[[5, 0], [39, 45]];

module Outage_letter0x46(detail=2) {
	Outage_chunk10x46(steps=detail);
} //end skeleton

module Outage_contour00x47_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[41, 24], [42, 24], [42.5, 24.0], 
		[43, 24], [43, 23], [43.0, 15.0], 
		[43, 7], [43, 6], [42.0, 4.5], 
		[41, 3], [40.0, 2.0], [39, 1], 
		[38.0, 0.5], [37, 0], [35, 0], 
		[23.5, 0.0], [12, 0], [11, 0], 
		[9.5, 0.5], [8, 1], [7.0, 2.0], 
		[6, 3], [5.5, 4.5], [5, 6], 
		[5, 7], [5.0, 22.0], [5, 37], 
		[5, 39], [5.5, 40.5], [6, 42], 
		[7.0, 43.0], [8, 44], [9.5, 44.5], 
		[11, 45], [12, 45], [25.5, 45.0], 
		[39, 45], [39, 45], [39.5, 44.5], 
		[40, 44], [40, 44], [40.0, 39.5], 
		[40, 35], [40, 35], [39.5, 34.5], 
		[39, 34], [39, 34], [28.0, 34.0], 
		[17, 34], [17, 34], [16.5, 33.5], 
		[16, 33], [16, 33], [16.0, 22.5], 
		[16, 12], [16, 12], [16.5, 11.5], 
		[17, 11], [17, 11], [23.5, 11.0], 
		[30, 11], [31, 11], [31.0, 11.5], 
		[31, 12], [31, 12], [31.0, 17.5], 
		[31, 23], [31, 24], [31.5, 24.0], 
		[32, 24], [33, 24], [37.0, 24.0], 
		[41, 24],[41.0, 24.0], ]);
}

module Outage_contour00x47_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([41, 24], [42, 24], [42.5, 24.0],steps,10);
	BezConic([39.5, 44.5], [40, 44], [40, 44],steps,10);
	BezConic([39.5, 34.5], [39, 34], [39, 34],steps,10);
	BezConic([16.5, 33.5], [16, 33], [16, 33],steps,10);
	BezConic([16.5, 11.5], [17, 11], [17, 11],steps,10);
	BezConic([30, 11], [31, 11], [31.0, 11.5],steps,10);
	BezConic([31.0, 11.5], [31, 12], [31, 12],steps,10);
	BezConic([31.5, 24.0], [32, 24], [33, 24],steps,10);
}
}

module Outage_contour00x47_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42.5, 24.0], [43, 24], [43, 23],steps,10);
	BezConic([43, 7], [43, 6], [42.0, 4.5],steps,10);
	BezConic([42.0, 4.5], [41, 3], [40.0, 2.0],steps,10);
	BezConic([40.0, 2.0], [39, 1], [38.0, 0.5],steps,10);
	BezConic([38.0, 0.5], [37, 0], [35, 0],steps,10);
	BezConic([12, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [12, 45],steps,10);
	BezConic([39, 45], [39, 45], [39.5, 44.5],steps,10);
	BezConic([40, 35], [40, 35], [39.5, 34.5],steps,10);
	BezConic([17, 34], [17, 34], [16.5, 33.5],steps,10);
	BezConic([16, 12], [16, 12], [16.5, 11.5],steps,10);
	BezConic([31, 23], [31, 24], [31.5, 24.0],steps,10);
}
}

module Outage_contour00x47(steps=2) {
	difference() {
		union() {
			Outage_contour00x47_skeleton();
			Outage_contour00x47_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x47_subtractive_curves(steps);
	}
}

module Outage_chunk10x47(steps=2) {
	difference() {
		Outage_contour00x47(steps);
		
	}
}

Outage_bbox0x47=[[5, 0], [43, 45]];

module Outage_letter0x47(detail=2) {
	Outage_chunk10x47(steps=detail);
} //end skeleton

module Outage_contour00x48_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[42, 45], [42, 45], [42.5, 44.5], 
		[43, 44], [43, 44], [43.0, 22.5], 
		[43, 1], [43, 1], [42.5, 0.5], 
		[42, 0], [42, 0], [37.5, 0.0], 
		[33, 0], [32, 0], [31.5, 0.5], 
		[31, 1], [31, 1], [31.0, 8.5], 
		[31, 16], [31, 17], [31.0, 17.0], 
		[31, 17], [30, 17], [24.0, 17.0], 
		[18, 17], [17, 17], [16.5, 17.0], 
		[16, 17], [16, 16], [16.0, 8.5], 
		[16, 1], [16, 0], [15, 0], 
		[10.5, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 22.5], [5, 44], 
		[5, 45], [6, 45], [10.5, 45.0], 
		[15, 45], [16, 45], [16, 44], 
		[16.0, 36.5], [16, 29], [16, 28], 
		[18, 28], [24.0, 28.0], [30, 28], 
		[31, 28], [31.0, 28.5], [31, 29], 
		[31, 29], [31.0, 36.5], [31, 44], 
		[31, 44], [31.5, 44.5], [32, 45], 
		[33, 45],[37.5, 45.0], ]);
}

module Outage_contour00x48_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42.5, 44.5], [43, 44], [43, 44],steps,10);
	BezConic([42.5, 0.5], [42, 0], [42, 0],steps,10);
	BezConic([31.5, 0.5], [31, 1], [31, 1],steps,10);
	BezConic([31, 16], [31, 17], [31.0, 17.0],steps,10);
	BezConic([31.0, 17.0], [31, 17], [30, 17],steps,10);
	BezConic([18, 17], [17, 17], [16.5, 17.0],steps,10);
	BezConic([16.5, 17.0], [16, 17], [16, 16],steps,10);
	BezConic([16, 29], [16, 28], [18, 28],steps,10);
	BezConic([30, 28], [31, 28], [31.0, 28.5],steps,10);
	BezConic([31.0, 28.5], [31, 29], [31, 29],steps,10);
	BezConic([31, 44], [31, 44], [31.5, 44.5],steps,10);
}
}

module Outage_contour00x48_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42, 45], [42, 45], [42.5, 44.5],steps,10);
	BezConic([43, 1], [43, 1], [42.5, 0.5],steps,10);
	BezConic([33, 0], [32, 0], [31.5, 0.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
	BezConic([31.5, 44.5], [32, 45], [33, 45],steps,10);
}
}

module Outage_contour00x48(steps=2) {
	difference() {
		union() {
			Outage_contour00x48_skeleton();
			Outage_contour00x48_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x48_additive_curves(steps);
	}
}

module Outage_chunk00x48(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x48(steps);
	}
}

Outage_bbox0x48=[[5, 0], [43, 45]];

module Outage_letter0x48(detail=2) {
	Outage_chunk00x48(steps=detail);
} //end skeleton

module Outage_contour00x49_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[16, 1], [16, 0], [15, 0], 
		[10.5, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 22.5], [5, 44], 
		[5, 45], [6, 45], [10.5, 45.0], 
		[15, 45], [16, 45], [16, 44], 
		[16.0, 22.5], ]);
}

module Outage_contour00x49_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour00x49_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
}
}

module Outage_contour00x49(steps=2) {
	difference() {
		union() {
			Outage_contour00x49_skeleton();
			Outage_contour00x49_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x49_subtractive_curves(steps);
	}
}

module Outage_chunk10x49(steps=2) {
	difference() {
		Outage_contour00x49(steps);
		
	}
}

Outage_bbox0x49=[[5, 0], [16, 45]];

module Outage_letter0x49(detail=2) {
	Outage_chunk10x49(steps=detail);
} //end skeleton

module Outage_contour00x4a_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[34, 45], [35, 45], [35.5, 44.5], 
		[36, 44], [36, 44], [36.0, 25.5], 
		[36, 7], [36, 6], [35.0, 4.5], 
		[34, 3], [33.0, 2.0], [32, 1], 
		[31.0, 0.5], [30, 0], [28, 0], 
		[18.5, 0.0], [9, 0], [7, 0], 
		[6.0, 0.5], [5, 1], [4.0, 2.0], 
		[3, 3], [2.0, 4.5], [1, 6], 
		[1, 7], [1.0, 14.0], [1, 21], 
		[1, 22], [3, 22], [7.0, 22.0], 
		[11, 22], [13, 22], [13, 21], 
		[13.0, 16.5], [13, 12], [13, 12], 
		[13.0, 11.5], [13, 11], [14, 11], 
		[18.5, 11.0], [23, 11], [24, 11], 
		[24.0, 11.5], [24, 12], [24, 12], 
		[24.0, 28.0], [24, 44], [24, 44], 
		[24.5, 44.5], [25, 45], [26, 45], 
		[30.0, 45.0], [34, 45], [34.0, 45.0], 
		 ]);
}

module Outage_contour00x4a_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35.5, 44.5], [36, 44], [36, 44],steps,10);
	BezConic([13.0, 11.5], [13, 11], [14, 11],steps,10);
	BezConic([23, 11], [24, 11], [24.0, 11.5],steps,10);
	BezConic([24.0, 11.5], [24, 12], [24, 12],steps,10);
	BezConic([24, 44], [24, 44], [24.5, 44.5],steps,10);
}
}

module Outage_contour00x4a_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([34, 45], [35, 45], [35.5, 44.5],steps,10);
	BezConic([36, 7], [36, 6], [35.0, 4.5],steps,10);
	BezConic([35.0, 4.5], [34, 3], [33.0, 2.0],steps,10);
	BezConic([33.0, 2.0], [32, 1], [31.0, 0.5],steps,10);
	BezConic([31.0, 0.5], [30, 0], [28, 0],steps,10);
	BezConic([9, 0], [7, 0], [6.0, 0.5],steps,10);
	BezConic([6.0, 0.5], [5, 1], [4.0, 2.0],steps,10);
	BezConic([4.0, 2.0], [3, 3], [2.0, 4.5],steps,10);
	BezConic([2.0, 4.5], [1, 6], [1, 7],steps,10);
	BezConic([1, 21], [1, 22], [3, 22],steps,10);
	BezConic([11, 22], [13, 22], [13, 21],steps,10);
	BezConic([13, 12], [13, 12], [13.0, 11.5],steps,10);
	BezConic([24.5, 44.5], [25, 45], [26, 45],steps,10);
}
}

module Outage_contour00x4a(steps=2) {
	difference() {
		union() {
			Outage_contour00x4a_skeleton();
			Outage_contour00x4a_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x4a_subtractive_curves(steps);
	}
}

module Outage_chunk10x4a(steps=2) {
	difference() {
		Outage_contour00x4a(steps);
		
	}
}

Outage_bbox0x4a=[[1, 0], [36, 45]];

module Outage_letter0x4a(detail=2) {
	Outage_chunk10x4a(steps=detail);
} //end skeleton

module Outage_contour00x4b_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[31, 26], [30, 26], [31, 25], 
		[38.5, 13.0], [46, 1], [46, 1], 
		[45.5, 0.5], [45, 0], [45, 0], 
		[39.5, 0.0], [34, 0], [34, 0], 
		[33.5, 0.5], [33, 1], [32, 1], 
		[27.5, 9.5], [23, 18], [23, 19], 
		[22, 19], [19.5, 16.0], [17, 13], 
		[17, 12], [16.5, 11.5], [16, 11], 
		[16, 11], [16.0, 6.0], [16, 1], 
		[16, 0], [15, 0], [10.5, 0.0], 
		[6, 0], [5, 0], [5, 1], 
		[5.0, 22.5], [5, 44], [5, 45], 
		[6, 45], [10.5, 45.0], [15, 45], 
		[16, 45], [16, 44], [16.0, 34.5], 
		[16, 25], [24.5, 34.5], [33, 44], 
		[33, 44], [33.5, 44.5], [34, 45], 
		[35, 45], [40.5, 45.0], [46, 45], 
		[46, 45], [46.0, 44.5], [46, 44], 
		[46, 44],[38.5, 35.0], ]);
}

module Outage_contour00x4b_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([31, 26], [30, 26], [31, 25],steps,10);
	BezConic([45.5, 0.5], [45, 0], [45, 0],steps,10);
	BezConic([34, 0], [34, 0], [33.5, 0.5],steps,10);
	BezConic([33.5, 0.5], [33, 1], [32, 1],steps,10);
	BezConic([23, 18], [23, 19], [22, 19],steps,10);
	BezConic([16.5, 11.5], [16, 11], [16, 11],steps,10);
	BezConic([33, 44], [33, 44], [33.5, 44.5],steps,10);
	BezConic([46.0, 44.5], [46, 44], [46, 44],steps,10);
}
}

module Outage_contour00x4b_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([46, 1], [46, 1], [45.5, 0.5],steps,10);
	BezConic([17, 13], [17, 12], [16.5, 11.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
	BezConic([33.5, 44.5], [34, 45], [35, 45],steps,10);
	BezConic([46, 45], [46, 45], [46.0, 44.5],steps,10);
}
}

module Outage_contour00x4b(steps=2) {
	difference() {
		union() {
			Outage_contour00x4b_skeleton();
			Outage_contour00x4b_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x4b_subtractive_curves(steps);
	}
}

module Outage_chunk10x4b(steps=2) {
	difference() {
		Outage_contour00x4b(steps);
		
	}
}

Outage_bbox0x4b=[[5, 0], [46, 45]];

module Outage_letter0x4b(detail=2) {
	Outage_chunk10x4b(steps=detail);
} //end skeleton

module Outage_contour00x4c_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[34, 11], [34, 11], [34.5, 10.5], 
		[35, 10], [35, 10], [35.0, 5.5], 
		[35, 1], [35, 1], [34.5, 0.5], 
		[34, 0], [34, 0], [20.0, 0.0], 
		[6, 0], [5, 0], [5, 1], 
		[5.0, 22.5], [5, 44], [5, 45], 
		[6, 45], [10.5, 45.0], [15, 45], 
		[16, 45], [16, 44], [16.0, 28.0], 
		[16, 12], [16, 12], [16.5, 11.5], 
		[17, 11], [18, 11], [26.0, 11.0], 
		 ]);
}

module Outage_contour00x4c_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([34.5, 10.5], [35, 10], [35, 10],steps,10);
	BezConic([34.5, 0.5], [34, 0], [34, 0],steps,10);
	BezConic([16.5, 11.5], [17, 11], [18, 11],steps,10);
}
}

module Outage_contour00x4c_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([34, 11], [34, 11], [34.5, 10.5],steps,10);
	BezConic([35, 1], [35, 1], [34.5, 0.5],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
	BezConic([16, 12], [16, 12], [16.5, 11.5],steps,10);
}
}

module Outage_contour00x4c(steps=2) {
	difference() {
		union() {
			Outage_contour00x4c_skeleton();
			Outage_contour00x4c_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x4c_subtractive_curves(steps);
	}
}

module Outage_chunk10x4c(steps=2) {
	difference() {
		Outage_contour00x4c(steps);
		
	}
}

Outage_bbox0x4c=[[5, 0], [35, 45]];

module Outage_letter0x4c(detail=2) {
	Outage_chunk10x4c(steps=detail);
} //end skeleton

module Outage_contour00x4d_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[45, 45], [46, 45], [47.5, 44.5], 
		[49, 44], [50.0, 43.0], [51, 42], 
		[51.5, 40.5], [52, 39], [52, 37], 
		[52.0, 19.0], [52, 1], [52, 1], 
		[52.0, 0.5], [52, 0], [51, 0], 
		[46.5, 0.0], [42, 0], [42, 0], 
		[41.5, 0.5], [41, 1], [41, 1], 
		[41.0, 17.5], [41, 34], [37.5, 34.0], 
		[34, 34], [34.0, 17.5], [34, 1], 
		[34, 1], [33.5, 0.5], [33, 0], 
		[33, 0], [29.0, 0.0], [25, 0], 
		[24, 0], [24.0, 0.5], [24, 1], 
		[24, 1], [24.0, 17.5], [24, 34], 
		[20.0, 34.0], [16, 34], [16.0, 17.5], 
		[16, 1], [16, 0], [15, 0], 
		[10.5, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 22.5], [5, 44], 
		[5, 45], [6, 45], [25.5, 45.0], 
		[45, 45],[45.0, 45.0], ]);
}

module Outage_contour00x4d_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42, 0], [42, 0], [41.5, 0.5],steps,10);
	BezConic([41.5, 0.5], [41, 1], [41, 1],steps,10);
	BezConic([33.5, 0.5], [33, 0], [33, 0],steps,10);
	BezConic([24.0, 0.5], [24, 1], [24, 1],steps,10);
}
}

module Outage_contour00x4d_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([45, 45], [46, 45], [47.5, 44.5],steps,10);
	BezConic([47.5, 44.5], [49, 44], [50.0, 43.0],steps,10);
	BezConic([50.0, 43.0], [51, 42], [51.5, 40.5],steps,10);
	BezConic([51.5, 40.5], [52, 39], [52, 37],steps,10);
	BezConic([52, 1], [52, 1], [52.0, 0.5],steps,10);
	BezConic([52.0, 0.5], [52, 0], [51, 0],steps,10);
	BezConic([34, 1], [34, 1], [33.5, 0.5],steps,10);
	BezConic([25, 0], [24, 0], [24.0, 0.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
}
}

module Outage_contour00x4d(steps=2) {
	difference() {
		union() {
			Outage_contour00x4d_skeleton();
			Outage_contour00x4d_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x4d_additive_curves(steps);
	}
}

module Outage_chunk00x4d(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x4d(steps);
	}
}

Outage_bbox0x4d=[[5, 0], [52, 45]];

module Outage_letter0x4d(detail=2) {
	Outage_chunk00x4d(steps=detail);
} //end skeleton

module Outage_contour00x4e_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[35, 45], [37, 45], [38.5, 44.5], 
		[40, 44], [41.0, 43.0], [42, 42], 
		[42.5, 40.5], [43, 39], [43, 37], 
		[43.0, 19.0], [43, 1], [43, 1], 
		[42.5, 0.5], [42, 0], [42, 0], 
		[37.5, 0.0], [33, 0], [32, 0], 
		[31.5, 0.5], [31, 1], [31, 1], 
		[31.0, 17.0], [31, 33], [31, 33], 
		[31.0, 33.5], [31, 34], [30, 34], 
		[24.0, 34.0], [18, 34], [17, 34], 
		[16.5, 33.5], [16, 33], [16, 33], 
		[16.0, 17.0], [16, 1], [16, 0], 
		[15, 0], [10.5, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 22.5], 
		[5, 44], [5, 45], [6, 45], 
		[20.5, 45.0], [35, 45], [35.0, 45.0], 
		 ]);
}

module Outage_contour00x4e_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42.5, 0.5], [42, 0], [42, 0],steps,10);
	BezConic([31.5, 0.5], [31, 1], [31, 1],steps,10);
	BezConic([31, 33], [31, 33], [31.0, 33.5],steps,10);
	BezConic([31.0, 33.5], [31, 34], [30, 34],steps,10);
	BezConic([18, 34], [17, 34], [16.5, 33.5],steps,10);
	BezConic([16.5, 33.5], [16, 33], [16, 33],steps,10);
}
}

module Outage_contour00x4e_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35, 45], [37, 45], [38.5, 44.5],steps,10);
	BezConic([38.5, 44.5], [40, 44], [41.0, 43.0],steps,10);
	BezConic([41.0, 43.0], [42, 42], [42.5, 40.5],steps,10);
	BezConic([42.5, 40.5], [43, 39], [43, 37],steps,10);
	BezConic([43, 1], [43, 1], [42.5, 0.5],steps,10);
	BezConic([33, 0], [32, 0], [31.5, 0.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
}
}

module Outage_contour00x4e(steps=2) {
	difference() {
		union() {
			Outage_contour00x4e_skeleton();
			Outage_contour00x4e_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x4e_subtractive_curves(steps);
	}
}

module Outage_chunk10x4e(steps=2) {
	difference() {
		Outage_contour00x4e(steps);
		
	}
}

Outage_bbox0x4e=[[5, 0], [43, 45]];

module Outage_letter0x4e(detail=2) {
	Outage_chunk10x4e(steps=detail);
} //end skeleton

module Outage_contour00x4f_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[35, 45], [37, 45], [38.0, 44.5], 
		[39, 44], [40.0, 43.0], [41, 42], 
		[42.0, 40.5], [43, 39], [43, 37], 
		[43.0, 22.0], [43, 7], [43, 6], 
		[42.0, 4.5], [41, 3], [40.0, 2.0], 
		[39, 1], [38.0, 0.5], [37, 0], 
		[35, 0], [23.5, 0.0], [12, 0], 
		[11, 0], [9.5, 0.5], [8, 1], 
		[7.0, 2.0], [6, 3], [5.5, 4.5], 
		[5, 6], [5, 7], [5.0, 22.0], 
		[5, 37], [5, 39], [5.5, 40.5], 
		[6, 42], [7.0, 43.0], [8, 44], 
		[9.5, 44.5], [11, 45], [12, 45], 
		[23.5, 45.0], ]);
}

module Outage_contour00x4f_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour00x4f_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35, 45], [37, 45], [38.0, 44.5],steps,10);
	BezConic([38.0, 44.5], [39, 44], [40.0, 43.0],steps,10);
	BezConic([40.0, 43.0], [41, 42], [42.0, 40.5],steps,10);
	BezConic([42.0, 40.5], [43, 39], [43, 37],steps,10);
	BezConic([43, 7], [43, 6], [42.0, 4.5],steps,10);
	BezConic([42.0, 4.5], [41, 3], [40.0, 2.0],steps,10);
	BezConic([40.0, 2.0], [39, 1], [38.0, 0.5],steps,10);
	BezConic([38.0, 0.5], [37, 0], [35, 0],steps,10);
	BezConic([12, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [12, 45],steps,10);
}
}

module Outage_contour00x4f(steps=2) {
	difference() {
		union() {
			Outage_contour00x4f_skeleton();
			Outage_contour00x4f_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x4f_subtractive_curves(steps);
	}
}

module Outage_contour10x4f_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[31, 34], [23.5, 34.0], [16, 34], 
		[16.0, 22.5], [16, 11], [23.5, 11.0], 
		[31, 11],[31.0, 22.5], ]);
}

module Outage_contour10x4f_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x4f_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x4f(steps=2) {
	difference() {
		union() {
			Outage_contour10x4f_skeleton();
			Outage_contour10x4f_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x4f_additive_curves(steps);
	}
}

module Outage_chunk10x4f(steps=2) {
	difference() {
		Outage_contour00x4f(steps);
		scale([1,1,1.1]) Outage_contour10x4f(steps);
	}
}

Outage_bbox0x4f=[[5, 0], [43, 45]];

module Outage_letter0x4f(detail=2) {
	Outage_chunk10x4f(steps=detail);
} //end skeleton

module Outage_contour00x50_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[32, 45], [33, 45], [34.5, 44.5], 
		[36, 44], [37.0, 43.0], [38, 42], 
		[38.5, 40.5], [39, 39], [39, 37], 
		[39.0, 28.5], [39, 20], [39, 19], 
		[38.5, 17.5], [38, 16], [37.0, 15.0], 
		[36, 14], [34.5, 13.5], [33, 13], 
		[32, 13], [25.0, 13.0], [18, 13], 
		[17, 13], [16.5, 12.5], [16, 12], 
		[16, 12], [16.0, 6.5], [16, 1], 
		[16, 0], [15, 0], [10.5, 0.0], 
		[6, 0], [5, 0], [5, 1], 
		[5.0, 22.5], [5, 44], [5, 45], 
		[6, 45],[19.0, 45.0], ]);
}

module Outage_contour00x50_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([18, 13], [17, 13], [16.5, 12.5],steps,10);
	BezConic([16.5, 12.5], [16, 12], [16, 12],steps,10);
}
}

module Outage_contour00x50_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([32, 45], [33, 45], [34.5, 44.5],steps,10);
	BezConic([34.5, 44.5], [36, 44], [37.0, 43.0],steps,10);
	BezConic([37.0, 43.0], [38, 42], [38.5, 40.5],steps,10);
	BezConic([38.5, 40.5], [39, 39], [39, 37],steps,10);
	BezConic([39, 20], [39, 19], [38.5, 17.5],steps,10);
	BezConic([38.5, 17.5], [38, 16], [37.0, 15.0],steps,10);
	BezConic([37.0, 15.0], [36, 14], [34.5, 13.5],steps,10);
	BezConic([34.5, 13.5], [33, 13], [32, 13],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
}
}

module Outage_contour00x50(steps=2) {
	difference() {
		union() {
			Outage_contour00x50_skeleton();
			Outage_contour00x50_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x50_subtractive_curves(steps);
	}
}

module Outage_contour10x50_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[28, 23], [28.0, 29.0], [28, 35], 
		[22.0, 35.0], [16, 35], [16.0, 29.0], 
		[16, 23],[22.0, 23.0], ]);
}

module Outage_contour10x50_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x50_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x50(steps=2) {
	difference() {
		union() {
			Outage_contour10x50_skeleton();
			Outage_contour10x50_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x50_additive_curves(steps);
	}
}

module Outage_chunk10x50(steps=2) {
	difference() {
		Outage_contour00x50(steps);
		scale([1,1,1.1]) Outage_contour10x50(steps);
	}
}

Outage_bbox0x50=[[5, 0], [39, 45]];

module Outage_letter0x50(detail=2) {
	Outage_chunk10x50(steps=detail);
} //end skeleton

module Outage_contour00x51_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[34, 45], [36, 45], [37.5, 44.5], 
		[39, 44], [40.0, 43.0], [41, 42], 
		[41.5, 40.5], [42, 39], [42, 37], 
		[42.0, 22.0], [42, 7], [42, 6], 
		[41.5, 4.5], [41, 3], [40.0, 2.0], 
		[39, 1], [37.5, 0.5], [36, 0], 
		[34, 0], [31.5, 0.0], [29, 0], 
		[29.0, -3.0], [29, -6], [29, -7], 
		[28.5, -7.0], [28, -7], [27, -7], 
		[23.0, -7.0], [19, -7], [18, -7], 
		[17.5, -7.0], [17, -7], [17, -6], 
		[17.0, -3.0], [17, 0], [14.5, 0.0], 
		[12, 0], [10, 0], [8.5, 0.5], 
		[7, 1], [6.0, 2.0], [5, 3], 
		[4.5, 4.5], [4, 6], [4, 7], 
		[4.0, 22.0], [4, 37], [4, 39], 
		[4.5, 40.5], [5, 42], [6.0, 43.0], 
		[7, 44], [8.5, 44.5], [10, 45], 
		[12, 45],[23.0, 45.0], ]);
}

module Outage_contour00x51_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([28.5, -7.0], [28, -7], [27, -7],steps,10);
	BezConic([19, -7], [18, -7], [17.5, -7.0],steps,10);
}
}

module Outage_contour00x51_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([34, 45], [36, 45], [37.5, 44.5],steps,10);
	BezConic([37.5, 44.5], [39, 44], [40.0, 43.0],steps,10);
	BezConic([40.0, 43.0], [41, 42], [41.5, 40.5],steps,10);
	BezConic([41.5, 40.5], [42, 39], [42, 37],steps,10);
	BezConic([42, 7], [42, 6], [41.5, 4.5],steps,10);
	BezConic([41.5, 4.5], [41, 3], [40.0, 2.0],steps,10);
	BezConic([40.0, 2.0], [39, 1], [37.5, 0.5],steps,10);
	BezConic([37.5, 0.5], [36, 0], [34, 0],steps,10);
	BezConic([29, -6], [29, -7], [28.5, -7.0],steps,10);
	BezConic([17.5, -7.0], [17, -7], [17, -6],steps,10);
	BezConic([12, 0], [10, 0], [8.5, 0.5],steps,10);
	BezConic([8.5, 0.5], [7, 1], [6.0, 2.0],steps,10);
	BezConic([6.0, 2.0], [5, 3], [4.5, 4.5],steps,10);
	BezConic([4.5, 4.5], [4, 6], [4, 7],steps,10);
	BezConic([4, 37], [4, 39], [4.5, 40.5],steps,10);
	BezConic([4.5, 40.5], [5, 42], [6.0, 43.0],steps,10);
	BezConic([6.0, 43.0], [7, 44], [8.5, 44.5],steps,10);
	BezConic([8.5, 44.5], [10, 45], [12, 45],steps,10);
}
}

module Outage_contour00x51(steps=2) {
	difference() {
		union() {
			Outage_contour00x51_skeleton();
			Outage_contour00x51_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x51_subtractive_curves(steps);
	}
}

module Outage_contour10x51_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[31, 34], [23.0, 34.0], [15, 34], 
		[15.0, 22.0], [15, 10], [23.0, 10.0], 
		[31, 10],[31.0, 22.0], ]);
}

module Outage_contour10x51_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x51_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x51(steps=2) {
	difference() {
		union() {
			Outage_contour10x51_skeleton();
			Outage_contour10x51_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x51_additive_curves(steps);
	}
}

module Outage_chunk10x51(steps=2) {
	difference() {
		Outage_contour00x51(steps);
		scale([1,1,1.1]) Outage_contour10x51(steps);
	}
}

Outage_bbox0x51=[[4, -7], [42, 45]];

module Outage_letter0x51(detail=2) {
	Outage_chunk10x51(steps=detail);
} //end skeleton

module Outage_contour00x52_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[44, 1], [44, 1], [43.5, 0.5], 
		[43, 0], [43, 0], [38.0, 0.0], 
		[33, 0], [32, 0], [31.5, 0.5], 
		[31, 1], [31, 1], [27.5, 7.0], 
		[24, 13], [24, 13], [24, 13], 
		[20.0, 13.0], [16, 13], [16, 13], 
		[16, 13], [16.0, 7.0], [16, 1], 
		[16, 0], [15, 0], [10.5, 0.0], 
		[6, 0], [4, 0], [4, 1], 
		[4.0, 22.5], [4, 44], [4, 45], 
		[6, 45], [20.5, 45.0], [35, 45], 
		[36, 45], [37.5, 44.5], [39, 44], 
		[40.0, 43.0], [41, 42], [41.5, 40.5], 
		[42, 39], [42, 37], [42.0, 28.5], 
		[42, 20], [42, 18], [40.5, 16.0], 
		[39, 14], [37, 13], [37.0, 13.0], 
		[37, 13], [36, 13], [37, 13], 
		[37, 13], [37, 13], [40.5, 7.0], 
		 ]);
}

module Outage_contour00x52_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([43.5, 0.5], [43, 0], [43, 0],steps,10);
	BezConic([31.5, 0.5], [31, 1], [31, 1],steps,10);
	BezConic([24, 13], [24, 13], [24, 13],steps,10);
	BezConic([16, 13], [16, 13], [16, 13],steps,10);
	BezConic([37, 13], [37, 13], [37, 13],steps,10);
}
}

module Outage_contour00x52_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([44, 1], [44, 1], [43.5, 0.5],steps,10);
	BezConic([33, 0], [32, 0], [31.5, 0.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [4, 0], [4, 1],steps,10);
	BezConic([4, 44], [4, 45], [6, 45],steps,10);
	BezConic([35, 45], [36, 45], [37.5, 44.5],steps,10);
	BezConic([37.5, 44.5], [39, 44], [40.0, 43.0],steps,10);
	BezConic([40.0, 43.0], [41, 42], [41.5, 40.5],steps,10);
	BezConic([41.5, 40.5], [42, 39], [42, 37],steps,10);
	BezConic([42, 20], [42, 18], [40.5, 16.0],steps,10);
	BezConic([40.5, 16.0], [39, 14], [37, 13],steps,10);
	BezConic([37, 13], [36, 13], [37, 13],steps,10);
}
}

module Outage_contour00x52(steps=2) {
	difference() {
		union() {
			Outage_contour00x52_skeleton();
			Outage_contour00x52_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x52_subtractive_curves(steps);
	}
}

module Outage_contour10x52_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[31, 34], [23.0, 34.0], [15, 34], 
		[15.0, 28.5], [15, 23], [23.0, 23.0], 
		[31, 23],[31.0, 28.5], ]);
}

module Outage_contour10x52_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x52_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x52(steps=2) {
	difference() {
		union() {
			Outage_contour10x52_skeleton();
			Outage_contour10x52_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x52_additive_curves(steps);
	}
}

module Outage_chunk10x52(steps=2) {
	difference() {
		Outage_contour00x52(steps);
		scale([1,1,1.1]) Outage_contour10x52(steps);
	}
}

Outage_bbox0x52=[[4, 0], [44, 45]];

module Outage_letter0x52(detail=2) {
	Outage_chunk10x52(steps=detail);
} //end skeleton

module Outage_contour00x53_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[32, 27], [33, 27], [34.5, 26.5], 
		[36, 26], [37.0, 25.0], [38, 24], 
		[38.5, 22.5], [39, 21], [39, 20], 
		[39.0, 13.5], [39, 7], [39, 6], 
		[38.5, 4.5], [38, 3], [37.0, 2.0], 
		[36, 1], [34.5, 0.5], [33, 0], 
		[32, 0], [19.0, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 5.0], 
		[5, 9], [5, 9], [5.5, 9.5], 
		[6, 10], [6, 10], [17.0, 10.0], 
		[28, 10], [28, 10], [28.5, 10.5], 
		[29, 11], [29, 11], [29.0, 14.0], 
		[29, 17], [29, 17], [28.5, 17.5], 
		[28, 18], [28, 18], [20.0, 18.0], 
		[12, 18], [11, 18], [9.5, 18.5], 
		[8, 19], [7.0, 20.0], [6, 21], 
		[5.5, 22.5], [5, 24], [5, 25], 
		[5.0, 31.0], [5, 37], [5, 39], 
		[5.5, 40.5], [6, 42], [7.0, 43.0], 
		[8, 44], [9.5, 44.5], [11, 45], 
		[12, 45], [24.5, 45.0], [37, 45], 
		[38, 45], [38, 44], [38.0, 40.0], 
		[38, 36], [38, 35], [37.5, 35.0], 
		[37, 35], [37, 35], [26.5, 35.0], 
		[16, 35], [16, 35], [15.5, 34.5], 
		[15, 34], [15, 33], [15.0, 30.5], 
		[15, 28], [15, 28], [15.5, 27.5], 
		[16, 27], [16, 27], [24.0, 27.0], 
		[32, 27],[32.0, 27.0], ]);
}

module Outage_contour00x53_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([5, 9], [5, 9], [5.5, 9.5],steps,10);
	BezConic([5.5, 9.5], [6, 10], [6, 10],steps,10);
	BezConic([28, 10], [28, 10], [28.5, 10.5],steps,10);
	BezConic([28.5, 10.5], [29, 11], [29, 11],steps,10);
	BezConic([29, 17], [29, 17], [28.5, 17.5],steps,10);
	BezConic([28.5, 17.5], [28, 18], [28, 18],steps,10);
	BezConic([37.5, 35.0], [37, 35], [37, 35],steps,10);
	BezConic([15.5, 34.5], [15, 34], [15, 33],steps,10);
	BezConic([15.5, 27.5], [16, 27], [16, 27],steps,10);
}
}

module Outage_contour00x53_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([32, 27], [33, 27], [34.5, 26.5],steps,10);
	BezConic([34.5, 26.5], [36, 26], [37.0, 25.0],steps,10);
	BezConic([37.0, 25.0], [38, 24], [38.5, 22.5],steps,10);
	BezConic([38.5, 22.5], [39, 21], [39, 20],steps,10);
	BezConic([39, 7], [39, 6], [38.5, 4.5],steps,10);
	BezConic([38.5, 4.5], [38, 3], [37.0, 2.0],steps,10);
	BezConic([37.0, 2.0], [36, 1], [34.5, 0.5],steps,10);
	BezConic([34.5, 0.5], [33, 0], [32, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([12, 18], [11, 18], [9.5, 18.5],steps,10);
	BezConic([9.5, 18.5], [8, 19], [7.0, 20.0],steps,10);
	BezConic([7.0, 20.0], [6, 21], [5.5, 22.5],steps,10);
	BezConic([5.5, 22.5], [5, 24], [5, 25],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [12, 45],steps,10);
	BezConic([37, 45], [38, 45], [38, 44],steps,10);
	BezConic([38, 36], [38, 35], [37.5, 35.0],steps,10);
	BezConic([16, 35], [16, 35], [15.5, 34.5],steps,10);
	BezConic([15, 28], [15, 28], [15.5, 27.5],steps,10);
}
}

module Outage_contour00x53(steps=2) {
	difference() {
		union() {
			Outage_contour00x53_skeleton();
			Outage_contour00x53_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x53_subtractive_curves(steps);
	}
}

module Outage_chunk10x53(steps=2) {
	difference() {
		Outage_contour00x53(steps);
		
	}
}

Outage_bbox0x53=[[5, 0], [39, 45]];

module Outage_letter0x53(detail=2) {
	Outage_chunk10x53(steps=detail);
} //end skeleton

module Outage_contour00x54_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[37, 35], [37, 35], [36.5, 34.5], 
		[36, 34], [36, 34], [31.0, 34.0], 
		[26, 34], [26, 34], [25.5, 33.5], 
		[25, 33], [25, 33], [25.0, 17.0], 
		[25, 1], [25, 1], [25.0, 0.5], 
		[25, 0], [24, 0], [19.5, 0.0], 
		[15, 0], [15, 0], [14.5, 0.5], 
		[14, 1], [14, 1], [14.0, 17.0], 
		[14, 33], [14, 33], [13.5, 33.5], 
		[13, 34], [13, 34], [8.5, 34.0], 
		[4, 34], [3, 34], [3.0, 34.5], 
		[3, 35], [3, 35], [3.0, 39.5], 
		[3, 44], [3, 45], [4, 45], 
		[8.5, 45.0], [13, 45], [14.0, 45.0], 
		[15, 45], [19.5, 45.0], [24, 45], 
		[25.0, 45.0], [26, 45], [31.0, 45.0], 
		[36, 45], [36, 45], [36.5, 44.5], 
		[37, 44], [37, 44], [37.0, 39.5], 
		 ]);
}

module Outage_contour00x54_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([36.5, 34.5], [36, 34], [36, 34],steps,10);
	BezConic([25.5, 33.5], [25, 33], [25, 33],steps,10);
	BezConic([15, 0], [15, 0], [14.5, 0.5],steps,10);
	BezConic([14.5, 0.5], [14, 1], [14, 1],steps,10);
	BezConic([14, 33], [14, 33], [13.5, 33.5],steps,10);
	BezConic([13.5, 33.5], [13, 34], [13, 34],steps,10);
	BezConic([3.0, 34.5], [3, 35], [3, 35],steps,10);
	BezConic([36.5, 44.5], [37, 44], [37, 44],steps,10);
}
}

module Outage_contour00x54_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([37, 35], [37, 35], [36.5, 34.5],steps,10);
	BezConic([26, 34], [26, 34], [25.5, 33.5],steps,10);
	BezConic([25, 1], [25, 1], [25.0, 0.5],steps,10);
	BezConic([25.0, 0.5], [25, 0], [24, 0],steps,10);
	BezConic([4, 34], [3, 34], [3.0, 34.5],steps,10);
	BezConic([3, 44], [3, 45], [4, 45],steps,10);
	BezConic([36, 45], [36, 45], [36.5, 44.5],steps,10);
}
}

module Outage_contour00x54(steps=2) {
	difference() {
		union() {
			Outage_contour00x54_skeleton();
			Outage_contour00x54_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x54_subtractive_curves(steps);
	}
}

module Outage_chunk10x54(steps=2) {
	difference() {
		Outage_contour00x54(steps);
		
	}
}

Outage_bbox0x54=[[3, 0], [37, 45]];

module Outage_letter0x54(detail=2) {
	Outage_chunk10x54(steps=detail);
} //end skeleton

module Outage_contour00x55_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[41, 45], [42, 45], [42.5, 44.5], 
		[43, 44], [43, 44], [43.0, 25.5], 
		[43, 7], [43, 6], [42.0, 4.5], 
		[41, 3], [40.0, 2.0], [39, 1], 
		[38.0, 0.5], [37, 0], [35, 0], 
		[24.0, 0.0], [13, 0], [11, 0], 
		[9.5, 0.5], [8, 1], [7.0, 2.0], 
		[6, 3], [5.5, 4.5], [5, 6], 
		[5, 7], [5.0, 25.5], [5, 44], 
		[5, 45], [6, 45], [10.5, 45.0], 
		[15, 45], [16, 45], [16, 44], 
		[16.0, 28.0], [16, 12], [16, 12], 
		[16.5, 11.5], [17, 11], [18, 11], 
		[24.0, 11.0], [30, 11], [31, 11], 
		[31.0, 11.5], [31, 12], [31, 12], 
		[31.0, 28.0], [31, 44], [31, 44], 
		[31.5, 44.5], [32, 45], [33, 45], 
		[37.0, 45.0], [41, 45], [41.0, 45.0], 
		 ]);
}

module Outage_contour00x55_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42.5, 44.5], [43, 44], [43, 44],steps,10);
	BezConic([16.5, 11.5], [17, 11], [18, 11],steps,10);
	BezConic([30, 11], [31, 11], [31.0, 11.5],steps,10);
	BezConic([31.0, 11.5], [31, 12], [31, 12],steps,10);
	BezConic([31, 44], [31, 44], [31.5, 44.5],steps,10);
}
}

module Outage_contour00x55_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([41, 45], [42, 45], [42.5, 44.5],steps,10);
	BezConic([43, 7], [43, 6], [42.0, 4.5],steps,10);
	BezConic([42.0, 4.5], [41, 3], [40.0, 2.0],steps,10);
	BezConic([40.0, 2.0], [39, 1], [38.0, 0.5],steps,10);
	BezConic([38.0, 0.5], [37, 0], [35, 0],steps,10);
	BezConic([13, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
	BezConic([16, 12], [16, 12], [16.5, 11.5],steps,10);
	BezConic([31.5, 44.5], [32, 45], [33, 45],steps,10);
}
}

module Outage_contour00x55(steps=2) {
	difference() {
		union() {
			Outage_contour00x55_skeleton();
			Outage_contour00x55_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x55_subtractive_curves(steps);
	}
}

module Outage_chunk10x55(steps=2) {
	difference() {
		Outage_contour00x55(steps);
		
	}
}

Outage_bbox0x55=[[5, 0], [43, 45]];

module Outage_letter0x55(detail=2) {
	Outage_chunk10x55(steps=detail);
} //end skeleton

module Outage_contour00x56_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[35, 0], [20.5, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 22.5], 
		[5, 44], [5, 45], [6, 45], 
		[10.5, 45.0], [15, 45], [16, 45], 
		[16, 44], [16.0, 28.0], [16, 12], 
		[16, 12], [16.5, 11.5], [17, 11], 
		[18, 11], [24.0, 11.0], [30, 11], 
		[31, 11], [31.0, 11.5], [31, 12], 
		[31, 12], [31.0, 28.0], [31, 44], 
		[31, 44], [31.5, 44.5], [32, 45], 
		[33, 45], [37.5, 45.0], [42, 45], 
		[42, 45], [42.5, 44.5], [43, 44], 
		[43, 44], [43.0, 25.5], [43, 7], 
		[43, 6], [42.5, 4.5], [42, 3], 
		[41.0, 2.0], [40, 1], [38.5, 0.5], 
		[37, 0], ]);
}

module Outage_contour00x56_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([16.5, 11.5], [17, 11], [18, 11],steps,10);
	BezConic([30, 11], [31, 11], [31.0, 11.5],steps,10);
	BezConic([31.0, 11.5], [31, 12], [31, 12],steps,10);
	BezConic([31, 44], [31, 44], [31.5, 44.5],steps,10);
	BezConic([42.5, 44.5], [43, 44], [43, 44],steps,10);
}
}

module Outage_contour00x56_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
	BezConic([16, 12], [16, 12], [16.5, 11.5],steps,10);
	BezConic([31.5, 44.5], [32, 45], [33, 45],steps,10);
	BezConic([42, 45], [42, 45], [42.5, 44.5],steps,10);
	BezConic([43, 7], [43, 6], [42.5, 4.5],steps,10);
	BezConic([42.5, 4.5], [42, 3], [41.0, 2.0],steps,10);
	BezConic([41.0, 2.0], [40, 1], [38.5, 0.5],steps,10);
	BezConic([38.5, 0.5], [37, 0], [35, 0],steps,10);
}
}

module Outage_contour00x56(steps=2) {
	difference() {
		union() {
			Outage_contour00x56_skeleton();
			Outage_contour00x56_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x56_subtractive_curves(steps);
	}
}

module Outage_chunk10x56(steps=2) {
	difference() {
		Outage_contour00x56(steps);
		
	}
}

Outage_bbox0x56=[[5, 0], [43, 45]];

module Outage_letter0x56(detail=2) {
	Outage_chunk10x56(steps=detail);
} //end skeleton

module Outage_contour00x57_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[51, 45], [52, 45], [52.0, 44.5], 
		[52, 44], [52, 44], [52.0, 25.5], 
		[52, 7], [52, 6], [51.5, 4.5], 
		[51, 3], [50.0, 2.0], [49, 1], 
		[47.5, 0.5], [46, 0], [45, 0], 
		[29.0, 0.0], [13, 0], [11, 0], 
		[9.5, 0.5], [8, 1], [7.0, 2.0], 
		[6, 3], [5.5, 4.5], [5, 6], 
		[5, 7], [5.0, 25.5], [5, 44], 
		[5, 45], [6, 45], [10.5, 45.0], 
		[15, 45], [16, 45], [16, 44], 
		[16.0, 27.5], [16, 11], [19.5, 11.0], 
		[23, 11], [23.0, 27.5], [23, 44], 
		[23, 44], [23.5, 44.5], [24, 45], 
		[25, 45], [29.0, 45.0], [33, 45], 
		[33, 45], [33.5, 44.5], [34, 44], 
		[34, 44], [34.0, 27.5], [34, 11], 
		[37.5, 11.0], [41, 11], [41.0, 27.5], 
		[41, 44], [41, 44], [41.5, 44.5], 
		[42, 45], [42, 45], [46.5, 45.0], 
		[51, 45],[51.0, 45.0], ]);
}

module Outage_contour00x57_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([52.0, 44.5], [52, 44], [52, 44],steps,10);
	BezConic([23, 44], [23, 44], [23.5, 44.5],steps,10);
	BezConic([33.5, 44.5], [34, 44], [34, 44],steps,10);
	BezConic([41, 44], [41, 44], [41.5, 44.5],steps,10);
	BezConic([41.5, 44.5], [42, 45], [42, 45],steps,10);
}
}

module Outage_contour00x57_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([51, 45], [52, 45], [52.0, 44.5],steps,10);
	BezConic([52, 7], [52, 6], [51.5, 4.5],steps,10);
	BezConic([51.5, 4.5], [51, 3], [50.0, 2.0],steps,10);
	BezConic([50.0, 2.0], [49, 1], [47.5, 0.5],steps,10);
	BezConic([47.5, 0.5], [46, 0], [45, 0],steps,10);
	BezConic([13, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
	BezConic([23.5, 44.5], [24, 45], [25, 45],steps,10);
	BezConic([33, 45], [33, 45], [33.5, 44.5],steps,10);
}
}

module Outage_contour00x57(steps=2) {
	difference() {
		union() {
			Outage_contour00x57_skeleton();
			Outage_contour00x57_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x57_subtractive_curves(steps);
	}
}

module Outage_chunk10x57(steps=2) {
	difference() {
		Outage_contour00x57(steps);
		
	}
}

Outage_bbox0x57=[[5, 0], [52, 45]];

module Outage_letter0x57(detail=2) {
	Outage_chunk10x57(steps=detail);
} //end skeleton

module Outage_contour00x58_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[47, 1], [48, 1], [47.5, 0.5], 
		[47, 0], [47, 0], [42.0, 0.0], 
		[37, 0], [37, 0], [36.5, 0.5], 
		[36, 1], [35, 1], [30.5, 7.5], 
		[26, 14], [21.5, 7.5], [17, 1], 
		[16, 1], [15.5, 0.5], [15, 0], 
		[15, 0], [10.0, 0.0], [5, 0], 
		[5, 0], [4.5, 0.5], [4, 1], 
		[5, 1], [11.5, 11.5], [18, 22], 
		[19, 23], [19.0, 23.5], [19, 24], 
		[18, 24], [11.5, 34.0], [5, 44], 
		[5, 44], [5.0, 44.5], [5, 45], 
		[6, 45], [11.0, 45.0], [16, 45], 
		[16, 45], [16.5, 44.5], [17, 44], 
		[17, 44], [21.5, 38.0], [26, 32], 
		[30.0, 38.0], [34, 44], [35, 44], 
		[35.5, 44.5], [36, 45], [36, 45], 
		[41.0, 45.0], [46, 45], [46, 45], 
		[46.5, 44.5], [47, 44], [46, 44], 
		[39.5, 34.0], [33, 24], [33, 24], 
		[33.0, 23.5], [33, 23], [33, 22], 
		[40.0, 11.5], [47, 1], [47.0, 1.0], 
		 ]);
}

module Outage_contour00x58_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([47.5, 0.5], [47, 0], [47, 0],steps,10);
	BezConic([37, 0], [37, 0], [36.5, 0.5],steps,10);
	BezConic([36.5, 0.5], [36, 1], [35, 1],steps,10);
	BezConic([17, 1], [16, 1], [15.5, 0.5],steps,10);
	BezConic([15.5, 0.5], [15, 0], [15, 0],steps,10);
	BezConic([5, 0], [5, 0], [4.5, 0.5],steps,10);
	BezConic([18, 22], [19, 23], [19.0, 23.5],steps,10);
	BezConic([19.0, 23.5], [19, 24], [18, 24],steps,10);
	BezConic([5, 44], [5, 44], [5.0, 44.5],steps,10);
	BezConic([16.5, 44.5], [17, 44], [17, 44],steps,10);
	BezConic([34, 44], [35, 44], [35.5, 44.5],steps,10);
	BezConic([35.5, 44.5], [36, 45], [36, 45],steps,10);
	BezConic([33.0, 23.5], [33, 23], [33, 22],steps,10);
}
}

module Outage_contour00x58_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([47, 1], [48, 1], [47.5, 0.5],steps,10);
	BezConic([4.5, 0.5], [4, 1], [5, 1],steps,10);
	BezConic([5.0, 44.5], [5, 45], [6, 45],steps,10);
	BezConic([16, 45], [16, 45], [16.5, 44.5],steps,10);
	BezConic([46, 45], [46, 45], [46.5, 44.5],steps,10);
	BezConic([46.5, 44.5], [47, 44], [46, 44],steps,10);
	BezConic([33, 24], [33, 24], [33.0, 23.5],steps,10);
}
}

module Outage_contour00x58(steps=2) {
	difference() {
		union() {
			Outage_contour00x58_skeleton();
			Outage_contour00x58_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x58_additive_curves(steps);
	}
}

module Outage_chunk00x58(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x58(steps);
	}
}

Outage_bbox0x58=[[4, 0], [48, 45]];

module Outage_letter0x58(detail=2) {
	Outage_chunk00x58(steps=detail);
} //end skeleton

module Outage_contour00x59_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[38, 45], [39, 45], [39.0, 44.5], 
		[39, 44], [39, 44], [39.0, 32.5], 
		[39, 21], [39, 19], [38.5, 17.5], 
		[38, 16], [37.0, 15.0], [36, 14], 
		[35.0, 13.5], [34, 13], [32, 13], 
		[29.5, 13.0], [27, 13], [27.0, 7.0], 
		[27, 1], [27, 1], [26.5, 0.5], 
		[26, 0], [26, 0], [21.5, 0.0], 
		[17, 0], [17, 0], [16.5, 0.5], 
		[16, 1], [16, 1], [16.0, 7.0], 
		[16, 13], [13.5, 13.0], [11, 13], 
		[9, 13], [8.0, 13.5], [7, 14], 
		[6.0, 15.0], [5, 16], [4.5, 17.5], 
		[4, 19], [4, 21], [4.0, 32.5], 
		[4, 44], [4, 45], [5, 45], 
		[9.0, 45.0], [13, 45], [14, 45], 
		[14.0, 44.5], [14, 44], [14, 44], 
		[14.0, 34.5], [14, 25], [14, 24], 
		[14.5, 23.5], [15, 23], [16, 23], 
		[21.5, 23.0], [27, 23], [29, 23], 
		[29, 25], [29.0, 34.5], [29, 44], 
		[29, 45], [30, 45], [34.0, 45.0], 
		[38, 45],[38.0, 45.0], ]);
}

module Outage_contour00x59_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39.0, 44.5], [39, 44], [39, 44],steps,10);
	BezConic([26.5, 0.5], [26, 0], [26, 0],steps,10);
	BezConic([17, 0], [17, 0], [16.5, 0.5],steps,10);
	BezConic([16.5, 0.5], [16, 1], [16, 1],steps,10);
	BezConic([14.0, 44.5], [14, 44], [14, 44],steps,10);
	BezConic([14, 25], [14, 24], [14.5, 23.5],steps,10);
	BezConic([14.5, 23.5], [15, 23], [16, 23],steps,10);
	BezConic([27, 23], [29, 23], [29, 25],steps,10);
}
}

module Outage_contour00x59_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([38, 45], [39, 45], [39.0, 44.5],steps,10);
	BezConic([39, 21], [39, 19], [38.5, 17.5],steps,10);
	BezConic([38.5, 17.5], [38, 16], [37.0, 15.0],steps,10);
	BezConic([37.0, 15.0], [36, 14], [35.0, 13.5],steps,10);
	BezConic([35.0, 13.5], [34, 13], [32, 13],steps,10);
	BezConic([27, 1], [27, 1], [26.5, 0.5],steps,10);
	BezConic([11, 13], [9, 13], [8.0, 13.5],steps,10);
	BezConic([8.0, 13.5], [7, 14], [6.0, 15.0],steps,10);
	BezConic([6.0, 15.0], [5, 16], [4.5, 17.5],steps,10);
	BezConic([4.5, 17.5], [4, 19], [4, 21],steps,10);
	BezConic([4, 44], [4, 45], [5, 45],steps,10);
	BezConic([13, 45], [14, 45], [14.0, 44.5],steps,10);
	BezConic([29, 44], [29, 45], [30, 45],steps,10);
}
}

module Outage_contour00x59(steps=2) {
	difference() {
		union() {
			Outage_contour00x59_skeleton();
			Outage_contour00x59_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x59_subtractive_curves(steps);
	}
}

module Outage_chunk10x59(steps=2) {
	difference() {
		Outage_contour00x59(steps);
		
	}
}

Outage_bbox0x59=[[4, 0], [39, 45]];

module Outage_letter0x59(detail=2) {
	Outage_chunk10x59(steps=detail);
} //end skeleton

module Outage_contour00x5a_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[39, 36], [39, 35], [39.0, 34.5], 
		[39, 34], [38, 33], [28.0, 21.5], 
		[18, 10], [28.0, 10.0], [38, 10], 
		[39, 10], [39.0, 9.5], [39, 9], 
		[39, 9], [39.0, 5.0], [39, 1], 
		[39, 1], [39.0, 0.5], [39, 0], 
		[38, 0], [22.0, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 5.0], 
		[5, 9], [5, 10], [5.0, 10.5], 
		[5, 11], [6, 11], [16.5, 23.0], 
		[27, 35], [17.0, 35.0], [7, 35], 
		[6, 35], [5.5, 35.0], [5, 35], 
		[5, 36], [5.0, 40.0], [5, 44], 
		[5, 44], [5.5, 44.5], [6, 45], 
		[7, 45], [22.5, 45.0], [38, 45], 
		[39, 45], [39.0, 44.5], [39, 44], 
		[39, 44],[39.0, 40.0], ]);
}

module Outage_contour00x5a_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39, 36], [39, 35], [39.0, 34.5],steps,10);
	BezConic([39.0, 9.5], [39, 9], [39, 9],steps,10);
	BezConic([5, 9], [5, 10], [5.0, 10.5],steps,10);
	BezConic([7, 35], [6, 35], [5.5, 35.0],steps,10);
	BezConic([5, 44], [5, 44], [5.5, 44.5],steps,10);
	BezConic([39.0, 44.5], [39, 44], [39, 44],steps,10);
}
}

module Outage_contour00x5a_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39.0, 34.5], [39, 34], [38, 33],steps,10);
	BezConic([38, 10], [39, 10], [39.0, 9.5],steps,10);
	BezConic([39, 1], [39, 1], [39.0, 0.5],steps,10);
	BezConic([39.0, 0.5], [39, 0], [38, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5.0, 10.5], [5, 11], [6, 11],steps,10);
	BezConic([5.5, 35.0], [5, 35], [5, 36],steps,10);
	BezConic([5.5, 44.5], [6, 45], [7, 45],steps,10);
	BezConic([38, 45], [39, 45], [39.0, 44.5],steps,10);
}
}

module Outage_contour00x5a(steps=2) {
	difference() {
		union() {
			Outage_contour00x5a_skeleton();
			Outage_contour00x5a_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x5a_subtractive_curves(steps);
	}
}

module Outage_chunk10x5a(steps=2) {
	difference() {
		Outage_contour00x5a(steps);
		
	}
}

Outage_bbox0x5a=[[5, 0], [39, 45]];

module Outage_letter0x5a(detail=2) {
	Outage_chunk10x5a(steps=detail);
} //end skeleton

module Outage_contour00x5b_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[6, 60], [6.5, 60.0], [7, 60], 
		[14.0, 60.0], [21, 60], [22.0, 60.0], 
		[23, 60], [23, 60], [23.5, 59.5], 
		[24, 59], [24, 59], [24.0, 58.0], 
		[24, 57], [24.0, 54.5], [24, 52], 
		[24.0, 51.5], [24, 51], [24, 50], 
		[23.5, 49.5], [23, 49], [23, 49], 
		[22.0, 49.0], [21, 49], [19.0, 49.0], 
		[17, 49], [17, 49], [16.5, 49.0], 
		[16, 49], [16, 48], [16.0, 22.5], 
		[16, -3], [16, -4], [16.5, -4.5], 
		[17, -5], [17, -5], [19.0, -5.0], 
		[21, -5], [22.0, -5.0], [23, -5], 
		[23, -5], [23.5, -5.0], [24, -5], 
		[24, -6], [24.0, -6.5], [24, -7], 
		[24.0, -10.0], [24, -13], [24.0, -13.5], 
		[24, -14], [24, -14], [23.5, -14.5], 
		[23, -15], [23, -15], [22.0, -15.0], 
		[21, -15], [14.0, -15.0], [7, -15], 
		[6.5, -15.0], [6, -15], [6, -15], 
		[5.5, -14.5], [5, -14], [5, -14], 
		[5.0, -13.5], [5, -13], [5.0, -12.5], 
		[5, -12], [5.0, -11.5], [5, -11], 
		[5.0, -9.0], [5, -7], [5.0, -6.0], 
		[5, -5], [5.0, -4.5], [5, -4], 
		[5.0, 22.5], [5, 49], [5.0, 49.5], 
		[5, 50], [5.0, 50.5], [5, 51], 
		[5.0, 53.0], [5, 55], [5.0, 55.5], 
		[5, 56], [5.0, 56.5], [5, 57], 
		[5.0, 58.0], [5, 59], [5, 59], 
		[5.5, 59.5],[6, 60], ]);
}

module Outage_contour00x5b_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([23.5, 59.5], [24, 59], [24, 59],steps,10);
	BezConic([23.5, 49.5], [23, 49], [23, 49],steps,10);
	BezConic([17, 49], [17, 49], [16.5, 49.0],steps,10);
	BezConic([16.5, 49.0], [16, 49], [16, 48],steps,10);
	BezConic([16, -3], [16, -4], [16.5, -4.5],steps,10);
	BezConic([16.5, -4.5], [17, -5], [17, -5],steps,10);
	BezConic([23, -5], [23, -5], [23.5, -5.0],steps,10);
	BezConic([23.5, -14.5], [23, -15], [23, -15],steps,10);
	BezConic([6, -15], [6, -15], [5.5, -14.5],steps,10);
	BezConic([5.5, -14.5], [5, -14], [5, -14],steps,10);
	BezConic([5, 59], [5, 59], [5.5, 59.5],steps,10);
	BezConic([5.5, 59.5], [6, 60], [6, 60],steps,10);
}
}

module Outage_contour00x5b_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([23, 60], [23, 60], [23.5, 59.5],steps,10);
	BezConic([24, 51], [24, 50], [23.5, 49.5],steps,10);
	BezConic([23.5, -5.0], [24, -5], [24, -6],steps,10);
	BezConic([24, -14], [24, -14], [23.5, -14.5],steps,10);
}
}

module Outage_contour00x5b(steps=2) {
	difference() {
		union() {
			Outage_contour00x5b_skeleton();
			Outage_contour00x5b_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x5b_additive_curves(steps);
	}
}

module Outage_chunk00x5b(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x5b(steps);
	}
}

Outage_bbox0x5b=[[5, -15], [24, 60]];

module Outage_letter0x5b(detail=2) {
	Outage_chunk00x5b(steps=detail);
} //end skeleton

module Outage_contour00x5c_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[23, -3], [23, -3], [23.0, -3.5], 
		[23, -4], [22, -4], [18.0, -5.0], 
		[14, -6], [14, -6], [13.5, -6.0], 
		[13, -6], [13, -5], [7.5, 21.5], 
		[2, 48], [2, 48], [2.0, 48.5], 
		[2, 49], [3, 49], [7.0, 50.0], 
		[11, 51], [11, 51], [11.5, 50.5], 
		[12, 50], [12, 50], [17.5, 23.5], 
		 ]);
}

module Outage_contour00x5c_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([14, -6], [14, -6], [13.5, -6.0],steps,10);
	BezConic([2, 48], [2, 48], [2.0, 48.5],steps,10);
	BezConic([11.5, 50.5], [12, 50], [12, 50],steps,10);
}
}

module Outage_contour00x5c_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([23, -3], [23, -3], [23.0, -3.5],steps,10);
	BezConic([23.0, -3.5], [23, -4], [22, -4],steps,10);
	BezConic([13.5, -6.0], [13, -6], [13, -5],steps,10);
	BezConic([2.0, 48.5], [2, 49], [3, 49],steps,10);
	BezConic([11, 51], [11, 51], [11.5, 50.5],steps,10);
}
}

module Outage_contour00x5c(steps=2) {
	difference() {
		union() {
			Outage_contour00x5c_skeleton();
			Outage_contour00x5c_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x5c_subtractive_curves(steps);
	}
}

module Outage_chunk10x5c(steps=2) {
	difference() {
		Outage_contour00x5c(steps);
		
	}
}

Outage_bbox0x5c=[[2, -6], [23, 51]];

module Outage_letter0x5c(detail=2) {
	Outage_chunk10x5c(steps=detail);
} //end skeleton

module Outage_contour00x5d_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[22, 60], [22, 60], [22.5, 59.5], 
		[23, 59], [23, 59], [23.0, 58.0], 
		[23, 57], [23.0, 56.5], [23, 56], 
		[23.0, 55.5], [23, 55], [23.0, 53.0], 
		[23, 51], [23.0, 50.5], [23, 50], 
		[23.0, 49.5], [23, 49], [23.0, 22.5], 
		[23, -4], [23.0, -4.5], [23, -5], 
		[23.0, -6.0], [23, -7], [23.0, -9.0], 
		[23, -11], [23.0, -11.5], [23, -12], 
		[23.0, -12.5], [23, -13], [23.0, -13.5], 
		[23, -14], [23, -14], [22.5, -14.5], 
		[22, -15], [22, -15], [21.5, -15.0], 
		[21, -15], [14.0, -15.0], [7, -15], 
		[6.5, -15.0], [6, -15], [5, -15], 
		[4.5, -14.5], [4, -14], [4, -14], 
		[4.0, -13.5], [4, -13], [4.0, -10.0], 
		[4, -7], [4.0, -6.5], [4, -6], 
		[4, -5], [4.5, -5.0], [5, -5], 
		[6, -5], [6.5, -5.0], [7, -5], 
		[9.0, -5.0], [11, -5], [12, -5], 
		[12.0, -4.5], [12, -4], [12, -3], 
		[12.0, 22.5], [12, 48], [12, 49], 
		[12.0, 49.0], [12, 49], [11, 49], 
		[9.0, 49.0], [7, 49], [6.5, 49.0], 
		[6, 49], [5, 49], [4.5, 49.5], 
		[4, 50], [4, 51], [4.0, 51.5], 
		[4, 52], [4.0, 54.5], [4, 57], 
		[4.0, 58.0], [4, 59], [4, 59], 
		[4.5, 59.5], [5, 60], [6, 60], 
		[6.5, 60.0], [7, 60], [14.0, 60.0], 
		[21, 60], [21.5, 60.0], [22, 60], 
		[22.0, 60.0], ]);
}

module Outage_contour00x5d_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([22.5, 59.5], [23, 59], [23, 59],steps,10);
	BezConic([22.5, -14.5], [22, -15], [22, -15],steps,10);
	BezConic([4.5, -14.5], [4, -14], [4, -14],steps,10);
	BezConic([4.5, -5.0], [5, -5], [6, -5],steps,10);
	BezConic([11, -5], [12, -5], [12.0, -4.5],steps,10);
	BezConic([12.0, -4.5], [12, -4], [12, -3],steps,10);
	BezConic([12, 48], [12, 49], [12.0, 49.0],steps,10);
	BezConic([12.0, 49.0], [12, 49], [11, 49],steps,10);
	BezConic([4, 59], [4, 59], [4.5, 59.5],steps,10);
}
}

module Outage_contour00x5d_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([22, 60], [22, 60], [22.5, 59.5],steps,10);
	BezConic([23, -14], [23, -14], [22.5, -14.5],steps,10);
	BezConic([6, -15], [5, -15], [4.5, -14.5],steps,10);
	BezConic([4, -6], [4, -5], [4.5, -5.0],steps,10);
	BezConic([6, 49], [5, 49], [4.5, 49.5],steps,10);
	BezConic([4.5, 49.5], [4, 50], [4, 51],steps,10);
	BezConic([4.5, 59.5], [5, 60], [6, 60],steps,10);
}
}

module Outage_contour00x5d(steps=2) {
	difference() {
		union() {
			Outage_contour00x5d_skeleton();
			Outage_contour00x5d_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x5d_additive_curves(steps);
	}
}

module Outage_chunk00x5d(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x5d(steps);
	}
}

Outage_bbox0x5d=[[4, -15], [23, 60]];

module Outage_letter0x5d(detail=2) {
	Outage_chunk00x5d(steps=detail);
} //end skeleton

module Outage_contour00x5e_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[30, 28], [30, 27], [29, 27], 
		[27.0, 27.0], [25, 27], [24, 27], 
		[23.5, 27.0], [23, 27], [23, 28], 
		[19.5, 36.5], [16, 45], [12.5, 36.5], 
		[9, 28], [9, 27], [8.5, 27.0], 
		[8, 27], [8, 27], [6.0, 27.0], 
		[4, 27], [2, 27], [3, 28], 
		[7.5, 39.0], [12, 50], [12, 50], 
		[12.5, 50.5], [13, 51], [14, 51], 
		[14.5, 51.0], [15, 51], [16.5, 51.0], 
		[18, 51], [18.5, 51.0], [19, 51], 
		[19, 51], [19.5, 50.5], [20, 50], 
		[20, 50], [25.0, 39.0], [30, 28], 
		[30.0, 28.0], ]);
}

module Outage_contour00x5e_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([25, 27], [24, 27], [23.5, 27.0],steps,10);
	BezConic([8.5, 27.0], [8, 27], [8, 27],steps,10);
	BezConic([12, 50], [12, 50], [12.5, 50.5],steps,10);
	BezConic([19.5, 50.5], [20, 50], [20, 50],steps,10);
}
}

module Outage_contour00x5e_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([30, 28], [30, 27], [29, 27],steps,10);
	BezConic([23.5, 27.0], [23, 27], [23, 28],steps,10);
	BezConic([9, 28], [9, 27], [8.5, 27.0],steps,10);
	BezConic([4, 27], [2, 27], [3, 28],steps,10);
	BezConic([12.5, 50.5], [13, 51], [14, 51],steps,10);
	BezConic([19, 51], [19, 51], [19.5, 50.5],steps,10);
}
}

module Outage_contour00x5e(steps=2) {
	difference() {
		union() {
			Outage_contour00x5e_skeleton();
			Outage_contour00x5e_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x5e_subtractive_curves(steps);
	}
}

module Outage_chunk10x5e(steps=2) {
	difference() {
		Outage_contour00x5e(steps);
		
	}
}

Outage_bbox0x5e=[[2, 27], [30, 51]];

module Outage_letter0x5e(detail=2) {
	Outage_chunk10x5e(steps=detail);
} //end skeleton

module Outage_contour00x5f_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[45, -10], [45, -10], [45.0, -10.5], 
		[45, -11], [44, -11], [25.0, -11.0], 
		[6, -11], [6, -11], [5.5, -10.5], 
		[5, -10], [5, -10], [5.0, -5.5], 
		[5, -1], [5, 0], [6, 0], 
		[25.0, 0.0], [44, 0], [45, 0], 
		[45.0, -0.5], [45, -1], [45, -1], 
		[45.0, -5.5], ]);
}

module Outage_contour00x5f_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([6, -11], [6, -11], [5.5, -10.5],steps,10);
	BezConic([5.5, -10.5], [5, -10], [5, -10],steps,10);
	BezConic([45.0, -0.5], [45, -1], [45, -1],steps,10);
}
}

module Outage_contour00x5f_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([45, -10], [45, -10], [45.0, -10.5],steps,10);
	BezConic([45.0, -10.5], [45, -11], [44, -11],steps,10);
	BezConic([5, -1], [5, 0], [6, 0],steps,10);
	BezConic([44, 0], [45, 0], [45.0, -0.5],steps,10);
}
}

module Outage_contour00x5f(steps=2) {
	difference() {
		union() {
			Outage_contour00x5f_skeleton();
			Outage_contour00x5f_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x5f_subtractive_curves(steps);
	}
}

module Outage_chunk10x5f(steps=2) {
	difference() {
		Outage_contour00x5f(steps);
		
	}
}

Outage_bbox0x5f=[[5, -11], [45, 0]];

module Outage_letter0x5f(detail=2) {
	Outage_chunk10x5f(steps=detail);
} //end skeleton

module Outage_contour00x60_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[3, 51], [3, 51], [2.5, 51.5], 
		[2, 52], [3, 53], [4.0, 55.5], 
		[5, 58], [5, 59], [5.5, 59.0], 
		[6, 59], [6, 59], [11.0, 56.0], 
		[16, 53], [17, 52], [17.0, 51.5], 
		[17, 51], [17, 51], [16.5, 50.5], 
		[16, 50], [16, 49], [15.5, 49.0], 
		[15, 49], [15, 49], [9.0, 50.0], 
		 ]);
}

module Outage_contour00x60_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([3, 51], [3, 51], [2.5, 51.5],steps,10);
	BezConic([5.5, 59.0], [6, 59], [6, 59],steps,10);
	BezConic([17.0, 51.5], [17, 51], [17, 51],steps,10);
	BezConic([15.5, 49.0], [15, 49], [15, 49],steps,10);
}
}

module Outage_contour00x60_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([2.5, 51.5], [2, 52], [3, 53],steps,10);
	BezConic([5, 58], [5, 59], [5.5, 59.0],steps,10);
	BezConic([16, 53], [17, 52], [17.0, 51.5],steps,10);
	BezConic([16, 50], [16, 49], [15.5, 49.0],steps,10);
}
}

module Outage_contour00x60(steps=2) {
	difference() {
		union() {
			Outage_contour00x60_skeleton();
			Outage_contour00x60_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x60_subtractive_curves(steps);
	}
}

module Outage_chunk10x60(steps=2) {
	difference() {
		Outage_contour00x60(steps);
		
	}
}

Outage_bbox0x60=[[2, 49], [17, 59]];

module Outage_letter0x60(detail=2) {
	Outage_chunk10x60(steps=detail);
} //end skeleton

module Outage_contour00x61_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[35, 45], [37, 45], [38.0, 44.5], 
		[39, 44], [40.0, 43.0], [41, 42], 
		[42.0, 40.5], [43, 39], [43, 37], 
		[43.0, 19.0], [43, 1], [43, 1], 
		[42.5, 0.5], [42, 0], [41, 0], 
		[37.0, 0.0], [33, 0], [32, 0], 
		[31.5, 0.5], [31, 1], [31, 1], 
		[31.0, 7.0], [31, 13], [31, 13], 
		[31.0, 13.5], [31, 14], [30, 14], 
		[24.0, 14.0], [18, 14], [17, 14], 
		[16.5, 13.5], [16, 13], [16, 13], 
		[16.0, 7.0], [16, 1], [16, 0], 
		[15, 0], [10.5, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 19.0], 
		[5, 37], [5, 39], [5.5, 40.5], 
		[6, 42], [7.0, 43.0], [8, 44], 
		[9.5, 44.5], [11, 45], [13, 45], 
		[24.0, 45.0], ]);
}

module Outage_contour00x61_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([31.5, 0.5], [31, 1], [31, 1],steps,10);
	BezConic([31, 13], [31, 13], [31.0, 13.5],steps,10);
	BezConic([31.0, 13.5], [31, 14], [30, 14],steps,10);
	BezConic([18, 14], [17, 14], [16.5, 13.5],steps,10);
	BezConic([16.5, 13.5], [16, 13], [16, 13],steps,10);
}
}

module Outage_contour00x61_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35, 45], [37, 45], [38.0, 44.5],steps,10);
	BezConic([38.0, 44.5], [39, 44], [40.0, 43.0],steps,10);
	BezConic([40.0, 43.0], [41, 42], [42.0, 40.5],steps,10);
	BezConic([42.0, 40.5], [43, 39], [43, 37],steps,10);
	BezConic([43, 1], [43, 1], [42.5, 0.5],steps,10);
	BezConic([42.5, 0.5], [42, 0], [41, 0],steps,10);
	BezConic([33, 0], [32, 0], [31.5, 0.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [13, 45],steps,10);
}
}

module Outage_contour00x61(steps=2) {
	difference() {
		union() {
			Outage_contour00x61_skeleton();
			Outage_contour00x61_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x61_subtractive_curves(steps);
	}
}

module Outage_contour10x61_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[31, 23], [31.0, 29.0], [31, 35], 
		[23.5, 35.0], [16, 35], [16.0, 29.0], 
		[16, 23],[23.5, 23.0], ]);
}

module Outage_contour10x61_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x61_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x61(steps=2) {
	difference() {
		union() {
			Outage_contour10x61_skeleton();
			Outage_contour10x61_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x61_additive_curves(steps);
	}
}

module Outage_chunk10x61(steps=2) {
	difference() {
		Outage_contour00x61(steps);
		scale([1,1,1.1]) Outage_contour10x61(steps);
	}
}

Outage_bbox0x61=[[5, 0], [43, 45]];

module Outage_letter0x61(detail=2) {
	Outage_chunk10x61(steps=detail);
} //end skeleton

module Outage_contour00x62_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[39, 23], [39, 23], [39.0, 22.5], 
		[39, 22], [39, 22], [40.5, 20.0], 
		[42, 18], [42, 18], [42.5, 17.5], 
		[43, 17], [43, 16], [43.0, 11.5], 
		[43, 7], [43, 6], [42.5, 4.5], 
		[42, 3], [41.0, 2.0], [40, 1], 
		[38.5, 0.5], [37, 0], [35, 0], 
		[20.5, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 22.5], [5, 44], 
		[5, 45], [6, 45], [20.5, 45.0], 
		[35, 45], [37, 45], [38.5, 44.5], 
		[40, 44], [41.0, 43.0], [42, 42], 
		[42.5, 40.5], [43, 39], [43, 37], 
		[43.0, 33.0], [43, 29], [43, 28], 
		[42.5, 27.5], [42, 27], [42, 27], 
		[40.5, 25.0], ]);
}

module Outage_contour00x62_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39.0, 22.5], [39, 22], [39, 22],steps,10);
	BezConic([42.5, 27.5], [42, 27], [42, 27],steps,10);
}
}

module Outage_contour00x62_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39, 23], [39, 23], [39.0, 22.5],steps,10);
	BezConic([42, 18], [42, 18], [42.5, 17.5],steps,10);
	BezConic([42.5, 17.5], [43, 17], [43, 16],steps,10);
	BezConic([43, 7], [43, 6], [42.5, 4.5],steps,10);
	BezConic([42.5, 4.5], [42, 3], [41.0, 2.0],steps,10);
	BezConic([41.0, 2.0], [40, 1], [38.5, 0.5],steps,10);
	BezConic([38.5, 0.5], [37, 0], [35, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([35, 45], [37, 45], [38.5, 44.5],steps,10);
	BezConic([38.5, 44.5], [40, 44], [41.0, 43.0],steps,10);
	BezConic([41.0, 43.0], [42, 42], [42.5, 40.5],steps,10);
	BezConic([42.5, 40.5], [43, 39], [43, 37],steps,10);
	BezConic([43, 29], [43, 28], [42.5, 27.5],steps,10);
}
}

module Outage_contour00x62(steps=2) {
	difference() {
		union() {
			Outage_contour00x62_skeleton();
			Outage_contour00x62_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x62_subtractive_curves(steps);
	}
}

module Outage_contour10x62_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[33, 19], [24.0, 19.0], [15, 19], 
		[15.0, 14.5], [15, 10], [24.0, 10.0], 
		[33, 10],[33.0, 14.5], ]);
}

module Outage_contour10x62_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x62_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x62(steps=2) {
	difference() {
		union() {
			Outage_contour10x62_skeleton();
			Outage_contour10x62_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x62_additive_curves(steps);
	}
}

module Outage_contour20x62_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[33, 35], [24.0, 35.0], [15, 35], 
		[15.0, 31.0], [15, 27], [24.0, 27.0], 
		[33, 27],[33.0, 31.0], ]);
}

module Outage_contour20x62_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour20x62_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour20x62(steps=2) {
	difference() {
		union() {
			Outage_contour20x62_skeleton();
			Outage_contour20x62_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour20x62_additive_curves(steps);
	}
}

module Outage_chunk10x62(steps=2) {
	difference() {
		Outage_contour00x62(steps);
		scale([1,1,1.1]) Outage_contour10x62(steps);
	scale([1,1,1.1]) Outage_contour20x62(steps);
	}
}

Outage_bbox0x62=[[5, 0], [43, 45]];

module Outage_letter0x62(detail=2) {
	Outage_chunk10x62(steps=detail);
} //end skeleton

module Outage_contour00x63_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[17, 34], [17, 34], [16.5, 33.5], 
		[16, 33], [16, 33], [16.0, 22.5], 
		[16, 12], [16, 12], [16.5, 11.5], 
		[17, 11], [17, 11], [27.5, 11.0], 
		[38, 11], [38, 11], [38.5, 10.5], 
		[39, 10], [39, 10], [39.0, 5.5], 
		[39, 1], [39, 1], [38.5, 0.5], 
		[38, 0], [38, 0], [31.5, 0.0], 
		[25, 0], [19.5, 0.0], [14, 0], 
		[13.0, 0.0], [12, 0], [11, 0], 
		[9.5, 0.5], [8, 1], [7.0, 2.0], 
		[6, 3], [5.5, 4.5], [5, 6], 
		[5, 7], [5.0, 8.0], [5, 9], 
		[5.0, 11.0], [5, 13], [5.0, 20.5], 
		[5, 28], [5.0, 30.0], [5, 32], 
		[5.0, 34.5], [5, 37], [5, 39], 
		[5.5, 40.5], [6, 42], [7.0, 43.0], 
		[8, 44], [9.5, 44.5], [11, 45], 
		[12, 45], [13.0, 45.0], [14, 45], 
		[26.0, 45.0], [38, 45], [38, 45], 
		[38.5, 44.5], [39, 44], [39, 44], 
		[39.0, 39.5], [39, 35], [39, 35], 
		[38.5, 34.5], [38, 34], [38, 34], 
		[27.5, 34.0], [17, 34], [17.0, 34.0], 
		 ]);
}

module Outage_contour00x63_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([16.5, 33.5], [16, 33], [16, 33],steps,10);
	BezConic([16.5, 11.5], [17, 11], [17, 11],steps,10);
	BezConic([38.5, 10.5], [39, 10], [39, 10],steps,10);
	BezConic([38.5, 0.5], [38, 0], [38, 0],steps,10);
	BezConic([38.5, 44.5], [39, 44], [39, 44],steps,10);
	BezConic([38.5, 34.5], [38, 34], [38, 34],steps,10);
}
}

module Outage_contour00x63_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([17, 34], [17, 34], [16.5, 33.5],steps,10);
	BezConic([16, 12], [16, 12], [16.5, 11.5],steps,10);
	BezConic([38, 11], [38, 11], [38.5, 10.5],steps,10);
	BezConic([39, 1], [39, 1], [38.5, 0.5],steps,10);
	BezConic([12, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [12, 45],steps,10);
	BezConic([38, 45], [38, 45], [38.5, 44.5],steps,10);
	BezConic([39, 35], [39, 35], [38.5, 34.5],steps,10);
}
}

module Outage_contour00x63(steps=2) {
	difference() {
		union() {
			Outage_contour00x63_skeleton();
			Outage_contour00x63_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x63_subtractive_curves(steps);
	}
}

module Outage_chunk10x63(steps=2) {
	difference() {
		Outage_contour00x63(steps);
		
	}
}

Outage_bbox0x63=[[5, 0], [39, 45]];

module Outage_letter0x63(detail=2) {
	Outage_chunk10x63(steps=detail);
} //end skeleton

module Outage_contour00x64_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[35, 45], [37, 45], [38.5, 44.5], 
		[40, 44], [41.0, 43.0], [42, 42], 
		[42.5, 40.5], [43, 39], [43, 37], 
		[43.0, 22.0], [43, 7], [43, 6], 
		[42.5, 4.5], [42, 3], [41.0, 2.0], 
		[40, 1], [38.5, 0.5], [37, 0], 
		[35, 0], [20.5, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 22.5], 
		[5, 44], [5, 45], [6, 45], 
		[20.5, 45.0], ]);
}

module Outage_contour00x64_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour00x64_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35, 45], [37, 45], [38.5, 44.5],steps,10);
	BezConic([38.5, 44.5], [40, 44], [41.0, 43.0],steps,10);
	BezConic([41.0, 43.0], [42, 42], [42.5, 40.5],steps,10);
	BezConic([42.5, 40.5], [43, 39], [43, 37],steps,10);
	BezConic([43, 7], [43, 6], [42.5, 4.5],steps,10);
	BezConic([42.5, 4.5], [42, 3], [41.0, 2.0],steps,10);
	BezConic([41.0, 2.0], [40, 1], [38.5, 0.5],steps,10);
	BezConic([38.5, 0.5], [37, 0], [35, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
}
}

module Outage_contour00x64(steps=2) {
	difference() {
		union() {
			Outage_contour00x64_skeleton();
			Outage_contour00x64_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x64_subtractive_curves(steps);
	}
}

module Outage_contour10x64_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[16, 11], [23.5, 11.0], [31, 11], 
		[31.0, 22.5], [31, 34], [23.5, 34.0], 
		[16, 34],[16.0, 22.5], ]);
}

module Outage_contour10x64_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x64_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x64(steps=2) {
	difference() {
		union() {
			Outage_contour10x64_skeleton();
			Outage_contour10x64_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x64_additive_curves(steps);
	}
}

module Outage_chunk10x64(steps=2) {
	difference() {
		Outage_contour00x64(steps);
		scale([1,1,1.1]) Outage_contour10x64(steps);
	}
}

Outage_bbox0x64=[[5, 0], [43, 45]];

module Outage_letter0x64(detail=2) {
	Outage_chunk10x64(steps=detail);
} //end skeleton

module Outage_contour00x65_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[38, 45], [39, 45], [39.0, 44.5], 
		[39, 44], [39, 44], [39.0, 42.0], 
		[39, 40], [39.0, 39.0], [39, 38], 
		[39.0, 37.0], [39, 36], [39, 35], 
		[39.0, 34.5], [39, 34], [38, 34], 
		[36.0, 34.0], [34, 34], [27.0, 34.0], 
		[20, 34], [18.5, 34.0], [17, 34], 
		[16, 34], [16, 34], [16.0, 30.5], 
		[16, 27], [16, 27], [17, 27], 
		[26.0, 27.0], [35, 27], [36, 27], 
		[36.0, 26.5], [36, 26], [36, 26], 
		[36.0, 22.5], [36, 19], [36, 19], 
		[36.0, 18.5], [36, 18], [35, 18], 
		[26.0, 18.0], [17, 18], [16, 18], 
		[16, 18], [16.0, 16.5], [16, 15], 
		[16.0, 14.5], [16, 14], [16.0, 12.5], 
		[16, 11], [16, 10], [17, 10], 
		[18.0, 10.0], [19, 10], [26.5, 10.0], 
		[34, 10], [36.0, 10.0], [38, 10], 
		[39, 10], [39.0, 10.0], [39, 10], 
		[39, 9], [39.0, 8.0], [39, 7], 
		[39.0, 5.0], [39, 3], [39.0, 2.0], 
		[39, 1], [39, 1], [39.0, 0.5], 
		[39, 0], [38, 0], [36.0, 0.0], 
		[34, 0], [22.0, 0.0], [10, 0], 
		[8.0, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 2.0], [5, 3], 
		[5.0, 22.0], [5, 41], [5.0, 42.5], 
		[5, 44], [5, 44], [5.5, 44.5], 
		[6, 45], [6, 45], [8.5, 45.0], 
		[11, 45], [23.5, 45.0], [36, 45], 
		[37.0, 45.0], [38, 45], [38.0, 45.0], 
		 ]);
}

module Outage_contour00x65_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39.0, 44.5], [39, 44], [39, 44],steps,10);
	BezConic([39, 36], [39, 35], [39.0, 34.5],steps,10);
	BezConic([17, 34], [16, 34], [16, 34],steps,10);
	BezConic([16, 27], [16, 27], [17, 27],steps,10);
	BezConic([36.0, 26.5], [36, 26], [36, 26],steps,10);
	BezConic([17, 18], [16, 18], [16, 18],steps,10);
	BezConic([16, 11], [16, 10], [17, 10],steps,10);
	BezConic([38, 10], [39, 10], [39.0, 10.0],steps,10);
	BezConic([5, 44], [5, 44], [5.5, 44.5],steps,10);
	BezConic([5.5, 44.5], [6, 45], [6, 45],steps,10);
}
}

module Outage_contour00x65_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([38, 45], [39, 45], [39.0, 44.5],steps,10);
	BezConic([39.0, 34.5], [39, 34], [38, 34],steps,10);
	BezConic([35, 27], [36, 27], [36.0, 26.5],steps,10);
	BezConic([36, 19], [36, 19], [36.0, 18.5],steps,10);
	BezConic([36.0, 18.5], [36, 18], [35, 18],steps,10);
	BezConic([39.0, 10.0], [39, 10], [39, 9],steps,10);
	BezConic([39, 1], [39, 1], [39.0, 0.5],steps,10);
	BezConic([39.0, 0.5], [39, 0], [38, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
}
}

module Outage_contour00x65(steps=2) {
	difference() {
		union() {
			Outage_contour00x65_skeleton();
			Outage_contour00x65_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x65_subtractive_curves(steps);
	}
}

module Outage_chunk10x65(steps=2) {
	difference() {
		Outage_contour00x65(steps);
		
	}
}

Outage_bbox0x65=[[5, 0], [39, 45]];

module Outage_letter0x65(detail=2) {
	Outage_chunk10x65(steps=detail);
} //end skeleton

module Outage_contour00x66_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[38, 45], [39, 45], [39.0, 44.5], 
		[39, 44], [39, 44], [39.0, 39.5], 
		[39, 35], [39, 35], [39.0, 34.5], 
		[39, 34], [38, 34], [27.5, 34.0], 
		[17, 34], [16, 34], [16, 34], 
		[16.0, 30.0], [16, 26], [16, 26], 
		[17, 26], [25.0, 26.0], [33, 26], 
		[33, 26], [33.5, 25.5], [34, 25], 
		[34, 25], [34.0, 21.0], [34, 17], 
		[34, 17], [33.5, 16.5], [33, 16], 
		[33, 16], [25.0, 16.0], [17, 16], 
		[16, 16], [16, 16], [16.0, 8.5], 
		[16, 1], [16, 0], [15, 0], 
		[10.5, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 22.5], [5, 44], 
		[5, 44], [5.5, 44.5], [6, 45], 
		[6, 45], [22.0, 45.0], [38, 45], 
		[38.0, 45.0], ]);
}

module Outage_contour00x66_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39.0, 44.5], [39, 44], [39, 44],steps,10);
	BezConic([17, 34], [16, 34], [16, 34],steps,10);
	BezConic([16, 26], [16, 26], [17, 26],steps,10);
	BezConic([33.5, 25.5], [34, 25], [34, 25],steps,10);
	BezConic([33.5, 16.5], [33, 16], [33, 16],steps,10);
	BezConic([17, 16], [16, 16], [16, 16],steps,10);
	BezConic([5, 44], [5, 44], [5.5, 44.5],steps,10);
	BezConic([5.5, 44.5], [6, 45], [6, 45],steps,10);
}
}

module Outage_contour00x66_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([38, 45], [39, 45], [39.0, 44.5],steps,10);
	BezConic([39, 35], [39, 35], [39.0, 34.5],steps,10);
	BezConic([39.0, 34.5], [39, 34], [38, 34],steps,10);
	BezConic([33, 26], [33, 26], [33.5, 25.5],steps,10);
	BezConic([34, 17], [34, 17], [33.5, 16.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
}
}

module Outage_contour00x66(steps=2) {
	difference() {
		union() {
			Outage_contour00x66_skeleton();
			Outage_contour00x66_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x66_subtractive_curves(steps);
	}
}

module Outage_chunk10x66(steps=2) {
	difference() {
		Outage_contour00x66(steps);
		
	}
}

Outage_bbox0x66=[[5, 0], [39, 45]];

module Outage_letter0x66(detail=2) {
	Outage_chunk10x66(steps=detail);
} //end skeleton

module Outage_contour00x67_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[41, 24], [42, 24], [42.5, 24.0], 
		[43, 24], [43, 23], [43.0, 15.0], 
		[43, 7], [43, 6], [42.0, 4.5], 
		[41, 3], [40.0, 2.0], [39, 1], 
		[38.0, 0.5], [37, 0], [35, 0], 
		[23.5, 0.0], [12, 0], [11, 0], 
		[9.5, 0.5], [8, 1], [7.0, 2.0], 
		[6, 3], [5.5, 4.5], [5, 6], 
		[5, 7], [5.0, 22.0], [5, 37], 
		[5, 39], [5.5, 40.5], [6, 42], 
		[7.0, 43.0], [8, 44], [9.5, 44.5], 
		[11, 45], [12, 45], [25.5, 45.0], 
		[39, 45], [39, 45], [39.5, 44.5], 
		[40, 44], [40, 44], [40.0, 39.5], 
		[40, 35], [40, 35], [39.5, 34.5], 
		[39, 34], [39, 34], [28.0, 34.0], 
		[17, 34], [17, 34], [16.5, 33.5], 
		[16, 33], [16, 33], [16.0, 22.5], 
		[16, 12], [16, 12], [16.5, 11.5], 
		[17, 11], [17, 11], [23.5, 11.0], 
		[30, 11], [31, 11], [31.0, 11.5], 
		[31, 12], [31, 12], [31.0, 17.5], 
		[31, 23], [31, 24], [31.5, 24.0], 
		[32, 24], [33, 24], [37.0, 24.0], 
		[41, 24],[41.0, 24.0], ]);
}

module Outage_contour00x67_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([41, 24], [42, 24], [42.5, 24.0],steps,10);
	BezConic([39.5, 44.5], [40, 44], [40, 44],steps,10);
	BezConic([39.5, 34.5], [39, 34], [39, 34],steps,10);
	BezConic([16.5, 33.5], [16, 33], [16, 33],steps,10);
	BezConic([16.5, 11.5], [17, 11], [17, 11],steps,10);
	BezConic([30, 11], [31, 11], [31.0, 11.5],steps,10);
	BezConic([31.0, 11.5], [31, 12], [31, 12],steps,10);
	BezConic([31.5, 24.0], [32, 24], [33, 24],steps,10);
}
}

module Outage_contour00x67_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42.5, 24.0], [43, 24], [43, 23],steps,10);
	BezConic([43, 7], [43, 6], [42.0, 4.5],steps,10);
	BezConic([42.0, 4.5], [41, 3], [40.0, 2.0],steps,10);
	BezConic([40.0, 2.0], [39, 1], [38.0, 0.5],steps,10);
	BezConic([38.0, 0.5], [37, 0], [35, 0],steps,10);
	BezConic([12, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [12, 45],steps,10);
	BezConic([39, 45], [39, 45], [39.5, 44.5],steps,10);
	BezConic([40, 35], [40, 35], [39.5, 34.5],steps,10);
	BezConic([17, 34], [17, 34], [16.5, 33.5],steps,10);
	BezConic([16, 12], [16, 12], [16.5, 11.5],steps,10);
	BezConic([31, 23], [31, 24], [31.5, 24.0],steps,10);
}
}

module Outage_contour00x67(steps=2) {
	difference() {
		union() {
			Outage_contour00x67_skeleton();
			Outage_contour00x67_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x67_subtractive_curves(steps);
	}
}

module Outage_chunk10x67(steps=2) {
	difference() {
		Outage_contour00x67(steps);
		
	}
}

Outage_bbox0x67=[[5, 0], [43, 45]];

module Outage_letter0x67(detail=2) {
	Outage_chunk10x67(steps=detail);
} //end skeleton

module Outage_contour00x68_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[42, 45], [42, 45], [42.5, 44.5], 
		[43, 44], [43, 44], [43.0, 22.5], 
		[43, 1], [43, 1], [42.5, 0.5], 
		[42, 0], [42, 0], [37.5, 0.0], 
		[33, 0], [32, 0], [31.5, 0.5], 
		[31, 1], [31, 1], [31.0, 8.5], 
		[31, 16], [31, 17], [31.0, 17.0], 
		[31, 17], [30, 17], [24.0, 17.0], 
		[18, 17], [17, 17], [16.5, 17.0], 
		[16, 17], [16, 16], [16.0, 8.5], 
		[16, 1], [16, 0], [15, 0], 
		[10.5, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 22.5], [5, 44], 
		[5, 45], [6, 45], [10.5, 45.0], 
		[15, 45], [16, 45], [16, 44], 
		[16.0, 36.5], [16, 29], [16, 28], 
		[18, 28], [24.0, 28.0], [30, 28], 
		[31, 28], [31.0, 28.5], [31, 29], 
		[31, 29], [31.0, 36.5], [31, 44], 
		[31, 44], [31.5, 44.5], [32, 45], 
		[33, 45],[37.5, 45.0], ]);
}

module Outage_contour00x68_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42.5, 44.5], [43, 44], [43, 44],steps,10);
	BezConic([42.5, 0.5], [42, 0], [42, 0],steps,10);
	BezConic([31.5, 0.5], [31, 1], [31, 1],steps,10);
	BezConic([31, 16], [31, 17], [31.0, 17.0],steps,10);
	BezConic([31.0, 17.0], [31, 17], [30, 17],steps,10);
	BezConic([18, 17], [17, 17], [16.5, 17.0],steps,10);
	BezConic([16.5, 17.0], [16, 17], [16, 16],steps,10);
	BezConic([16, 29], [16, 28], [18, 28],steps,10);
	BezConic([30, 28], [31, 28], [31.0, 28.5],steps,10);
	BezConic([31.0, 28.5], [31, 29], [31, 29],steps,10);
	BezConic([31, 44], [31, 44], [31.5, 44.5],steps,10);
}
}

module Outage_contour00x68_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42, 45], [42, 45], [42.5, 44.5],steps,10);
	BezConic([43, 1], [43, 1], [42.5, 0.5],steps,10);
	BezConic([33, 0], [32, 0], [31.5, 0.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
	BezConic([31.5, 44.5], [32, 45], [33, 45],steps,10);
}
}

module Outage_contour00x68(steps=2) {
	difference() {
		union() {
			Outage_contour00x68_skeleton();
			Outage_contour00x68_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x68_additive_curves(steps);
	}
}

module Outage_chunk00x68(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x68(steps);
	}
}

Outage_bbox0x68=[[5, 0], [43, 45]];

module Outage_letter0x68(detail=2) {
	Outage_chunk00x68(steps=detail);
} //end skeleton

module Outage_contour00x69_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[16, 1], [16, 0], [15, 0], 
		[10.5, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 22.5], [5, 44], 
		[5, 45], [6, 45], [10.5, 45.0], 
		[15, 45], [16, 45], [16, 44], 
		[16.0, 22.5], ]);
}

module Outage_contour00x69_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour00x69_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
}
}

module Outage_contour00x69(steps=2) {
	difference() {
		union() {
			Outage_contour00x69_skeleton();
			Outage_contour00x69_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x69_subtractive_curves(steps);
	}
}

module Outage_chunk10x69(steps=2) {
	difference() {
		Outage_contour00x69(steps);
		
	}
}

Outage_bbox0x69=[[5, 0], [16, 45]];

module Outage_letter0x69(detail=2) {
	Outage_chunk10x69(steps=detail);
} //end skeleton

module Outage_contour00x6a_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[34, 45], [35, 45], [35.5, 44.5], 
		[36, 44], [36, 44], [36.0, 25.5], 
		[36, 7], [36, 6], [35.0, 4.5], 
		[34, 3], [33.0, 2.0], [32, 1], 
		[31.0, 0.5], [30, 0], [28, 0], 
		[18.5, 0.0], [9, 0], [7, 0], 
		[6.0, 0.5], [5, 1], [4.0, 2.0], 
		[3, 3], [2.0, 4.5], [1, 6], 
		[1, 7], [1.0, 14.0], [1, 21], 
		[1, 22], [3, 22], [7.0, 22.0], 
		[11, 22], [13, 22], [13, 21], 
		[13.0, 16.5], [13, 12], [13, 12], 
		[13.0, 11.5], [13, 11], [14, 11], 
		[18.5, 11.0], [23, 11], [24, 11], 
		[24.0, 11.5], [24, 12], [24, 12], 
		[24.0, 28.0], [24, 44], [24, 44], 
		[24.5, 44.5], [25, 45], [26, 45], 
		[30.0, 45.0], [34, 45], [34.0, 45.0], 
		 ]);
}

module Outage_contour00x6a_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35.5, 44.5], [36, 44], [36, 44],steps,10);
	BezConic([13.0, 11.5], [13, 11], [14, 11],steps,10);
	BezConic([23, 11], [24, 11], [24.0, 11.5],steps,10);
	BezConic([24.0, 11.5], [24, 12], [24, 12],steps,10);
	BezConic([24, 44], [24, 44], [24.5, 44.5],steps,10);
}
}

module Outage_contour00x6a_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([34, 45], [35, 45], [35.5, 44.5],steps,10);
	BezConic([36, 7], [36, 6], [35.0, 4.5],steps,10);
	BezConic([35.0, 4.5], [34, 3], [33.0, 2.0],steps,10);
	BezConic([33.0, 2.0], [32, 1], [31.0, 0.5],steps,10);
	BezConic([31.0, 0.5], [30, 0], [28, 0],steps,10);
	BezConic([9, 0], [7, 0], [6.0, 0.5],steps,10);
	BezConic([6.0, 0.5], [5, 1], [4.0, 2.0],steps,10);
	BezConic([4.0, 2.0], [3, 3], [2.0, 4.5],steps,10);
	BezConic([2.0, 4.5], [1, 6], [1, 7],steps,10);
	BezConic([1, 21], [1, 22], [3, 22],steps,10);
	BezConic([11, 22], [13, 22], [13, 21],steps,10);
	BezConic([13, 12], [13, 12], [13.0, 11.5],steps,10);
	BezConic([24.5, 44.5], [25, 45], [26, 45],steps,10);
}
}

module Outage_contour00x6a(steps=2) {
	difference() {
		union() {
			Outage_contour00x6a_skeleton();
			Outage_contour00x6a_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x6a_subtractive_curves(steps);
	}
}

module Outage_chunk10x6a(steps=2) {
	difference() {
		Outage_contour00x6a(steps);
		
	}
}

Outage_bbox0x6a=[[1, 0], [36, 45]];

module Outage_letter0x6a(detail=2) {
	Outage_chunk10x6a(steps=detail);
} //end skeleton

module Outage_contour00x6b_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[31, 26], [30, 26], [31, 25], 
		[38.5, 13.0], [46, 1], [46, 1], 
		[45.5, 0.5], [45, 0], [45, 0], 
		[39.5, 0.0], [34, 0], [34, 0], 
		[33.5, 0.5], [33, 1], [32, 1], 
		[27.5, 9.5], [23, 18], [23, 19], 
		[22, 19], [19.5, 16.0], [17, 13], 
		[17, 12], [16.5, 11.5], [16, 11], 
		[16, 11], [16.0, 6.0], [16, 1], 
		[16, 0], [15, 0], [10.5, 0.0], 
		[6, 0], [5, 0], [5, 1], 
		[5.0, 22.5], [5, 44], [5, 45], 
		[6, 45], [10.5, 45.0], [15, 45], 
		[16, 45], [16, 44], [16.0, 34.5], 
		[16, 25], [24.5, 34.5], [33, 44], 
		[33, 44], [33.5, 44.5], [34, 45], 
		[35, 45], [40.5, 45.0], [46, 45], 
		[46, 45], [46.0, 44.5], [46, 44], 
		[46, 44],[38.5, 35.0], ]);
}

module Outage_contour00x6b_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([31, 26], [30, 26], [31, 25],steps,10);
	BezConic([45.5, 0.5], [45, 0], [45, 0],steps,10);
	BezConic([34, 0], [34, 0], [33.5, 0.5],steps,10);
	BezConic([33.5, 0.5], [33, 1], [32, 1],steps,10);
	BezConic([23, 18], [23, 19], [22, 19],steps,10);
	BezConic([16.5, 11.5], [16, 11], [16, 11],steps,10);
	BezConic([33, 44], [33, 44], [33.5, 44.5],steps,10);
	BezConic([46.0, 44.5], [46, 44], [46, 44],steps,10);
}
}

module Outage_contour00x6b_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([46, 1], [46, 1], [45.5, 0.5],steps,10);
	BezConic([17, 13], [17, 12], [16.5, 11.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
	BezConic([33.5, 44.5], [34, 45], [35, 45],steps,10);
	BezConic([46, 45], [46, 45], [46.0, 44.5],steps,10);
}
}

module Outage_contour00x6b(steps=2) {
	difference() {
		union() {
			Outage_contour00x6b_skeleton();
			Outage_contour00x6b_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x6b_subtractive_curves(steps);
	}
}

module Outage_chunk10x6b(steps=2) {
	difference() {
		Outage_contour00x6b(steps);
		
	}
}

Outage_bbox0x6b=[[5, 0], [46, 45]];

module Outage_letter0x6b(detail=2) {
	Outage_chunk10x6b(steps=detail);
} //end skeleton

module Outage_contour00x6c_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[34, 11], [34, 11], [34.5, 10.5], 
		[35, 10], [35, 10], [35.0, 5.5], 
		[35, 1], [35, 1], [34.5, 0.5], 
		[34, 0], [34, 0], [20.0, 0.0], 
		[6, 0], [5, 0], [5, 1], 
		[5.0, 22.5], [5, 44], [5, 45], 
		[6, 45], [10.5, 45.0], [15, 45], 
		[16, 45], [16, 44], [16.0, 28.0], 
		[16, 12], [16, 12], [16.5, 11.5], 
		[17, 11], [18, 11], [26.0, 11.0], 
		 ]);
}

module Outage_contour00x6c_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([34.5, 10.5], [35, 10], [35, 10],steps,10);
	BezConic([34.5, 0.5], [34, 0], [34, 0],steps,10);
	BezConic([16.5, 11.5], [17, 11], [18, 11],steps,10);
}
}

module Outage_contour00x6c_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([34, 11], [34, 11], [34.5, 10.5],steps,10);
	BezConic([35, 1], [35, 1], [34.5, 0.5],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
	BezConic([16, 12], [16, 12], [16.5, 11.5],steps,10);
}
}

module Outage_contour00x6c(steps=2) {
	difference() {
		union() {
			Outage_contour00x6c_skeleton();
			Outage_contour00x6c_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x6c_subtractive_curves(steps);
	}
}

module Outage_chunk10x6c(steps=2) {
	difference() {
		Outage_contour00x6c(steps);
		
	}
}

Outage_bbox0x6c=[[5, 0], [35, 45]];

module Outage_letter0x6c(detail=2) {
	Outage_chunk10x6c(steps=detail);
} //end skeleton

module Outage_contour00x6d_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[55, 45], [56, 45], [56.0, 44.5], 
		[56, 44], [56, 44], [56.0, 22.5], 
		[56, 1], [56, 1], [56.0, 0.5], 
		[56, 0], [55, 0], [50.5, 0.0], 
		[46, 0], [46, 0], [45.5, 0.5], 
		[45, 1], [45, 1], [45.0, 12.5], 
		[45, 24], [43.0, 18.5], [41, 13], 
		[40, 11], [39.0, 9.0], [38, 7], 
		[37.5, 5.5], [37, 4], [36.5, 3.0], 
		[36, 2], [36, 2], [36.0, 1.5], 
		[36, 1], [36, 1], [35.5, 0.5], 
		[35, 0], [34, 0], [30.5, 0.0], 
		[27, 0], [26, 0], [25.5, 0.5], 
		[25, 1], [25, 1], [25.0, 1.5], 
		[25, 2], [25, 2], [24.5, 3.0], 
		[24, 4], [23.5, 5.5], [23, 7], 
		[22.0, 9.0], [21, 11], [20, 13], 
		[18, 18], [16, 24], [16.0, 12.5], 
		[16, 1], [16, 0], [15, 0], 
		[10.5, 0.0], [6, 0], [5, 0], 
		[5, 1], [5.0, 22.5], [5, 44], 
		[5, 44], [6, 45], [6, 45], 
		[6, 45], [6.0, 45.0], [6, 45], 
		[10.5, 45.0], [15, 45], [15.5, 45.0], 
		[16, 45], [16, 45], [16.5, 44.5], 
		[17, 44], [18, 44], [24.5, 29.0], 
		[31, 14], [37.5, 29.0], [44, 44], 
		[44, 44], [44.5, 44.5], [45, 45], 
		[45, 45], [45.5, 45.0], [46, 45], 
		[50.5, 45.0], [55, 45], [55.0, 45.0], 
		[55, 45], [55.0, 45.0], [55, 45], 
		[55.0, 45.0], ]);
}

module Outage_contour00x6d_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([56.0, 44.5], [56, 44], [56, 44],steps,10);
	BezConic([46, 0], [46, 0], [45.5, 0.5],steps,10);
	BezConic([45.5, 0.5], [45, 1], [45, 1],steps,10);
	BezConic([39.0, 9.0], [38, 7], [37.5, 5.5],steps,10);
	BezConic([36.5, 3.0], [36, 2], [36, 2],steps,10);
	BezConic([25.5, 0.5], [25, 1], [25, 1],steps,10);
	BezConic([25, 2], [25, 2], [24.5, 3.0],steps,10);
	BezConic([23.5, 5.5], [23, 7], [22.0, 9.0],steps,10);
	BezConic([5, 44], [5, 44], [6, 45],steps,10);
	BezConic([6, 45], [6, 45], [6, 45],steps,10);
	BezConic([16.5, 44.5], [17, 44], [18, 44],steps,10);
	BezConic([44, 44], [44, 44], [44.5, 44.5],steps,10);
	BezConic([44.5, 44.5], [45, 45], [45, 45],steps,10);
}
}

module Outage_contour00x6d_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([55, 45], [56, 45], [56.0, 44.5],steps,10);
	BezConic([56, 1], [56, 1], [56.0, 0.5],steps,10);
	BezConic([56.0, 0.5], [56, 0], [55, 0],steps,10);
	BezConic([41, 13], [40, 11], [39.0, 9.0],steps,10);
	BezConic([37.5, 5.5], [37, 4], [36.5, 3.0],steps,10);
	BezConic([36, 1], [36, 1], [35.5, 0.5],steps,10);
	BezConic([35.5, 0.5], [35, 0], [34, 0],steps,10);
	BezConic([27, 0], [26, 0], [25.5, 0.5],steps,10);
	BezConic([24.5, 3.0], [24, 4], [23.5, 5.5],steps,10);
	BezConic([22.0, 9.0], [21, 11], [20, 13],steps,10);
	BezConic([20, 13], [18, 18], [16, 24],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([16, 45], [16, 45], [16.5, 44.5],steps,10);
}
}

module Outage_contour00x6d(steps=2) {
	difference() {
		union() {
			Outage_contour00x6d_skeleton();
			Outage_contour00x6d_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x6d_additive_curves(steps);
	}
}

module Outage_chunk00x6d(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x6d(steps);
	}
}

Outage_bbox0x6d=[[5, 0], [56, 45]];

module Outage_letter0x6d(detail=2) {
	Outage_chunk00x6d(steps=detail);
} //end skeleton

module Outage_contour00x6e_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[42, 45], [42, 45], [42.5, 44.5], 
		[43, 44], [43, 44], [43.0, 22.5], 
		[43, 1], [43, 1], [42.5, 0.5], 
		[42, 0], [42, 0], [37.5, 0.0], 
		[33, 0], [32.5, 0.0], [32, 0], 
		[32, 0], [31.5, 0.5], [31, 1], 
		[31, 1], [23.5, 14.0], [16, 27], 
		[16.0, 14.0], [16, 1], [16, 0], 
		[15, 0], [10.5, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 22.5], 
		[5, 44], [5, 45], [6, 45], 
		[10.5, 45.0], [15, 45], [16, 45], 
		[16.5, 44.5], [17, 44], [17, 44], 
		[24.0, 31.0], [31, 18], [31.0, 31.0], 
		[31, 44], [31, 44], [31.5, 44.5], 
		[32, 45], [33, 45], [37.5, 45.0], 
		[42, 45],[42.0, 45.0], ]);
}

module Outage_contour00x6e_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42.5, 44.5], [43, 44], [43, 44],steps,10);
	BezConic([42.5, 0.5], [42, 0], [42, 0],steps,10);
	BezConic([32, 0], [32, 0], [31.5, 0.5],steps,10);
	BezConic([31.5, 0.5], [31, 1], [31, 1],steps,10);
	BezConic([16.5, 44.5], [17, 44], [17, 44],steps,10);
	BezConic([31, 44], [31, 44], [31.5, 44.5],steps,10);
}
}

module Outage_contour00x6e_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42, 45], [42, 45], [42.5, 44.5],steps,10);
	BezConic([43, 1], [43, 1], [42.5, 0.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16.5, 44.5],steps,10);
	BezConic([31.5, 44.5], [32, 45], [33, 45],steps,10);
}
}

module Outage_contour00x6e(steps=2) {
	difference() {
		union() {
			Outage_contour00x6e_skeleton();
			Outage_contour00x6e_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x6e_additive_curves(steps);
	}
}

module Outage_chunk00x6e(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x6e(steps);
	}
}

Outage_bbox0x6e=[[5, 0], [43, 45]];

module Outage_letter0x6e(detail=2) {
	Outage_chunk00x6e(steps=detail);
} //end skeleton

module Outage_contour00x6f_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[35, 45], [37, 45], [38.0, 44.5], 
		[39, 44], [40.0, 43.0], [41, 42], 
		[42.0, 40.5], [43, 39], [43, 37], 
		[43.0, 22.0], [43, 7], [43, 6], 
		[42.0, 4.5], [41, 3], [40.0, 2.0], 
		[39, 1], [38.0, 0.5], [37, 0], 
		[35, 0], [23.5, 0.0], [12, 0], 
		[11, 0], [9.5, 0.5], [8, 1], 
		[7.0, 2.0], [6, 3], [5.5, 4.5], 
		[5, 6], [5, 7], [5.0, 22.0], 
		[5, 37], [5, 39], [5.5, 40.5], 
		[6, 42], [7.0, 43.0], [8, 44], 
		[9.5, 44.5], [11, 45], [12, 45], 
		[23.5, 45.0], ]);
}

module Outage_contour00x6f_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour00x6f_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([35, 45], [37, 45], [38.0, 44.5],steps,10);
	BezConic([38.0, 44.5], [39, 44], [40.0, 43.0],steps,10);
	BezConic([40.0, 43.0], [41, 42], [42.0, 40.5],steps,10);
	BezConic([42.0, 40.5], [43, 39], [43, 37],steps,10);
	BezConic([43, 7], [43, 6], [42.0, 4.5],steps,10);
	BezConic([42.0, 4.5], [41, 3], [40.0, 2.0],steps,10);
	BezConic([40.0, 2.0], [39, 1], [38.0, 0.5],steps,10);
	BezConic([38.0, 0.5], [37, 0], [35, 0],steps,10);
	BezConic([12, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [12, 45],steps,10);
}
}

module Outage_contour00x6f(steps=2) {
	difference() {
		union() {
			Outage_contour00x6f_skeleton();
			Outage_contour00x6f_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x6f_subtractive_curves(steps);
	}
}

module Outage_contour10x6f_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[31, 34], [23.5, 34.0], [16, 34], 
		[16.0, 22.5], [16, 11], [23.5, 11.0], 
		[31, 11],[31.0, 22.5], ]);
}

module Outage_contour10x6f_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x6f_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x6f(steps=2) {
	difference() {
		union() {
			Outage_contour10x6f_skeleton();
			Outage_contour10x6f_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x6f_additive_curves(steps);
	}
}

module Outage_chunk10x6f(steps=2) {
	difference() {
		Outage_contour00x6f(steps);
		scale([1,1,1.1]) Outage_contour10x6f(steps);
	}
}

Outage_bbox0x6f=[[5, 0], [43, 45]];

module Outage_letter0x6f(detail=2) {
	Outage_chunk10x6f(steps=detail);
} //end skeleton

module Outage_contour00x70_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[32, 45], [33, 45], [34.5, 44.5], 
		[36, 44], [37.0, 43.0], [38, 42], 
		[38.5, 40.5], [39, 39], [39, 37], 
		[39.0, 28.5], [39, 20], [39, 19], 
		[38.5, 17.5], [38, 16], [37.0, 15.0], 
		[36, 14], [34.5, 13.5], [33, 13], 
		[32, 13], [25.0, 13.0], [18, 13], 
		[17, 13], [16.5, 12.5], [16, 12], 
		[16, 12], [16.0, 6.5], [16, 1], 
		[16, 0], [15, 0], [10.5, 0.0], 
		[6, 0], [5, 0], [5, 1], 
		[5.0, 22.5], [5, 44], [5, 45], 
		[6, 45],[19.0, 45.0], ]);
}

module Outage_contour00x70_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([18, 13], [17, 13], [16.5, 12.5],steps,10);
	BezConic([16.5, 12.5], [16, 12], [16, 12],steps,10);
}
}

module Outage_contour00x70_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([32, 45], [33, 45], [34.5, 44.5],steps,10);
	BezConic([34.5, 44.5], [36, 44], [37.0, 43.0],steps,10);
	BezConic([37.0, 43.0], [38, 42], [38.5, 40.5],steps,10);
	BezConic([38.5, 40.5], [39, 39], [39, 37],steps,10);
	BezConic([39, 20], [39, 19], [38.5, 17.5],steps,10);
	BezConic([38.5, 17.5], [38, 16], [37.0, 15.0],steps,10);
	BezConic([37.0, 15.0], [36, 14], [34.5, 13.5],steps,10);
	BezConic([34.5, 13.5], [33, 13], [32, 13],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
}
}

module Outage_contour00x70(steps=2) {
	difference() {
		union() {
			Outage_contour00x70_skeleton();
			Outage_contour00x70_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x70_subtractive_curves(steps);
	}
}

module Outage_contour10x70_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[28, 23], [28.0, 29.0], [28, 35], 
		[22.0, 35.0], [16, 35], [16.0, 29.0], 
		[16, 23],[22.0, 23.0], ]);
}

module Outage_contour10x70_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x70_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x70(steps=2) {
	difference() {
		union() {
			Outage_contour10x70_skeleton();
			Outage_contour10x70_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x70_additive_curves(steps);
	}
}

module Outage_chunk10x70(steps=2) {
	difference() {
		Outage_contour00x70(steps);
		scale([1,1,1.1]) Outage_contour10x70(steps);
	}
}

Outage_bbox0x70=[[5, 0], [39, 45]];

module Outage_letter0x70(detail=2) {
	Outage_chunk10x70(steps=detail);
} //end skeleton

module Outage_contour00x71_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[34, 45], [36, 45], [37.0, 44.5], 
		[38, 44], [39.0, 43.0], [40, 42], 
		[41.0, 40.5], [42, 39], [42, 37], 
		[42.0, 22.0], [42, 7], [42, 6], 
		[41.0, 4.5], [40, 3], [39.0, 2.0], 
		[38, 1], [37.0, 0.5], [36, 0], 
		[34, 0], [33.5, 0.0], [33, 0], 
		[33, 0], [33, 0], [34.5, -3.0], 
		[36, -6], [37, -7], [36.5, -7.0], 
		[36, -7], [36, -7], [30.5, -7.0], 
		[25, -7], [25, -7], [24.5, -7.0], 
		[24, -7], [23, -6], [21.5, -3.0], 
		[20, 0], [20, 0], [20, 0], 
		[15.5, 0.0], [11, 0], [10, 0], 
		[8.5, 0.5], [7, 1], [6.0, 2.0], 
		[5, 3], [4.5, 4.5], [4, 6], 
		[4, 7], [4.0, 22.0], [4, 37], 
		[4, 39], [4.5, 40.5], [5, 42], 
		[6.0, 43.0], [7, 44], [8.5, 44.5], 
		[10, 45], [11, 45], [22.5, 45.0], 
		 ]);
}

module Outage_contour00x71_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([33, 0], [33, 0], [33, 0],steps,10);
	BezConic([36.5, -7.0], [36, -7], [36, -7],steps,10);
	BezConic([25, -7], [25, -7], [24.5, -7.0],steps,10);
	BezConic([20, 0], [20, 0], [20, 0],steps,10);
}
}

module Outage_contour00x71_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([34, 45], [36, 45], [37.0, 44.5],steps,10);
	BezConic([37.0, 44.5], [38, 44], [39.0, 43.0],steps,10);
	BezConic([39.0, 43.0], [40, 42], [41.0, 40.5],steps,10);
	BezConic([41.0, 40.5], [42, 39], [42, 37],steps,10);
	BezConic([42, 7], [42, 6], [41.0, 4.5],steps,10);
	BezConic([41.0, 4.5], [40, 3], [39.0, 2.0],steps,10);
	BezConic([39.0, 2.0], [38, 1], [37.0, 0.5],steps,10);
	BezConic([37.0, 0.5], [36, 0], [34, 0],steps,10);
	BezConic([36, -6], [37, -7], [36.5, -7.0],steps,10);
	BezConic([24.5, -7.0], [24, -7], [23, -6],steps,10);
	BezConic([11, 0], [10, 0], [8.5, 0.5],steps,10);
	BezConic([8.5, 0.5], [7, 1], [6.0, 2.0],steps,10);
	BezConic([6.0, 2.0], [5, 3], [4.5, 4.5],steps,10);
	BezConic([4.5, 4.5], [4, 6], [4, 7],steps,10);
	BezConic([4, 37], [4, 39], [4.5, 40.5],steps,10);
	BezConic([4.5, 40.5], [5, 42], [6.0, 43.0],steps,10);
	BezConic([6.0, 43.0], [7, 44], [8.5, 44.5],steps,10);
	BezConic([8.5, 44.5], [10, 45], [11, 45],steps,10);
}
}

module Outage_contour00x71(steps=2) {
	difference() {
		union() {
			Outage_contour00x71_skeleton();
			Outage_contour00x71_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x71_subtractive_curves(steps);
	}
}

module Outage_contour10x71_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[15, 10], [22.5, 10.0], [30, 10], 
		[30.0, 22.0], [30, 34], [22.5, 34.0], 
		[15, 34],[15.0, 22.0], ]);
}

module Outage_contour10x71_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x71_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x71(steps=2) {
	difference() {
		union() {
			Outage_contour10x71_skeleton();
			Outage_contour10x71_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x71_additive_curves(steps);
	}
}

module Outage_chunk10x71(steps=2) {
	difference() {
		Outage_contour00x71(steps);
		scale([1,1,1.1]) Outage_contour10x71(steps);
	}
}

Outage_bbox0x71=[[4, -7], [42, 45]];

module Outage_letter0x71(detail=2) {
	Outage_chunk10x71(steps=detail);
} //end skeleton

module Outage_contour00x72_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[44, 1], [44, 1], [44.0, 0.5], 
		[44, 0], [44, 0], [38.5, 0.0], 
		[33, 0], [33, 0], [32.5, 0.5], 
		[32, 1], [32, 1], [28.5, 7.0], 
		[25, 13], [25, 13], [24, 13], 
		[20.5, 13.0], [17, 13], [16, 13], 
		[16, 13], [16.0, 7.0], [16, 1], 
		[16, 0], [15, 0], [10.5, 0.0], 
		[6, 0], [5, 0], [5, 1], 
		[5.0, 22.5], [5, 44], [5, 45], 
		[6, 45], [20.5, 45.0], [35, 45], 
		[37, 45], [38.5, 44.5], [40, 44], 
		[41.0, 43.0], [42, 42], [42.5, 40.5], 
		[43, 39], [43, 37], [43.0, 28.5], 
		[43, 20], [43, 18], [41.5, 16.0], 
		[40, 14], [38, 13], [37.5, 13.0], 
		[37, 13], [37, 13], [37, 13], 
		[37, 13], [37, 13], [40.5, 7.0], 
		 ]);
}

module Outage_contour00x72_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([44.0, 0.5], [44, 0], [44, 0],steps,10);
	BezConic([33, 0], [33, 0], [32.5, 0.5],steps,10);
	BezConic([32.5, 0.5], [32, 1], [32, 1],steps,10);
	BezConic([25, 13], [25, 13], [24, 13],steps,10);
	BezConic([17, 13], [16, 13], [16, 13],steps,10);
	BezConic([37, 13], [37, 13], [37, 13],steps,10);
	BezConic([37, 13], [37, 13], [37, 13],steps,10);
}
}

module Outage_contour00x72_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([44, 1], [44, 1], [44.0, 0.5],steps,10);
	BezConic([16, 1], [16, 0], [15, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([35, 45], [37, 45], [38.5, 44.5],steps,10);
	BezConic([38.5, 44.5], [40, 44], [41.0, 43.0],steps,10);
	BezConic([41.0, 43.0], [42, 42], [42.5, 40.5],steps,10);
	BezConic([42.5, 40.5], [43, 39], [43, 37],steps,10);
	BezConic([43, 20], [43, 18], [41.5, 16.0],steps,10);
	BezConic([41.5, 16.0], [40, 14], [38, 13],steps,10);
}
}

module Outage_contour00x72(steps=2) {
	difference() {
		union() {
			Outage_contour00x72_skeleton();
			Outage_contour00x72_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x72_subtractive_curves(steps);
	}
}

module Outage_contour10x72_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[31, 34], [23.5, 34.0], [16, 34], 
		[16.0, 28.5], [16, 23], [23.5, 23.0], 
		[31, 23],[31.0, 28.5], ]);
}

module Outage_contour10x72_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x72_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
}
}

module Outage_contour10x72(steps=2) {
	difference() {
		union() {
			Outage_contour10x72_skeleton();
			Outage_contour10x72_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour10x72_additive_curves(steps);
	}
}

module Outage_chunk10x72(steps=2) {
	difference() {
		Outage_contour00x72(steps);
		scale([1,1,1.1]) Outage_contour10x72(steps);
	}
}

Outage_bbox0x72=[[5, 0], [44, 45]];

module Outage_letter0x72(detail=2) {
	Outage_chunk10x72(steps=detail);
} //end skeleton

module Outage_contour00x73_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[32, 27], [33, 27], [34.5, 26.5], 
		[36, 26], [37.0, 25.0], [38, 24], 
		[38.5, 22.5], [39, 21], [39, 20], 
		[39.0, 13.5], [39, 7], [39, 6], 
		[38.5, 4.5], [38, 3], [37.0, 2.0], 
		[36, 1], [34.5, 0.5], [33, 0], 
		[32, 0], [19.0, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 5.0], 
		[5, 9], [5, 9], [5.5, 9.5], 
		[6, 10], [6, 10], [17.0, 10.0], 
		[28, 10], [28, 10], [28.5, 10.5], 
		[29, 11], [29, 11], [29.0, 14.0], 
		[29, 17], [29, 17], [28.5, 17.5], 
		[28, 18], [28, 18], [20.0, 18.0], 
		[12, 18], [11, 18], [9.5, 18.5], 
		[8, 19], [7.0, 20.0], [6, 21], 
		[5.5, 22.5], [5, 24], [5, 25], 
		[5.0, 31.0], [5, 37], [5, 39], 
		[5.5, 40.5], [6, 42], [7.0, 43.0], 
		[8, 44], [9.5, 44.5], [11, 45], 
		[12, 45], [24.5, 45.0], [37, 45], 
		[38, 45], [38, 44], [38.0, 40.0], 
		[38, 36], [38, 35], [37.5, 35.0], 
		[37, 35], [37, 35], [26.5, 35.0], 
		[16, 35], [16, 35], [15.5, 34.5], 
		[15, 34], [15, 33], [15.0, 30.5], 
		[15, 28], [15, 28], [15.5, 27.5], 
		[16, 27], [16, 27], [24.0, 27.0], 
		[32, 27],[32.0, 27.0], ]);
}

module Outage_contour00x73_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([5, 9], [5, 9], [5.5, 9.5],steps,10);
	BezConic([5.5, 9.5], [6, 10], [6, 10],steps,10);
	BezConic([28, 10], [28, 10], [28.5, 10.5],steps,10);
	BezConic([28.5, 10.5], [29, 11], [29, 11],steps,10);
	BezConic([29, 17], [29, 17], [28.5, 17.5],steps,10);
	BezConic([28.5, 17.5], [28, 18], [28, 18],steps,10);
	BezConic([37.5, 35.0], [37, 35], [37, 35],steps,10);
	BezConic([15.5, 34.5], [15, 34], [15, 33],steps,10);
	BezConic([15.5, 27.5], [16, 27], [16, 27],steps,10);
}
}

module Outage_contour00x73_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([32, 27], [33, 27], [34.5, 26.5],steps,10);
	BezConic([34.5, 26.5], [36, 26], [37.0, 25.0],steps,10);
	BezConic([37.0, 25.0], [38, 24], [38.5, 22.5],steps,10);
	BezConic([38.5, 22.5], [39, 21], [39, 20],steps,10);
	BezConic([39, 7], [39, 6], [38.5, 4.5],steps,10);
	BezConic([38.5, 4.5], [38, 3], [37.0, 2.0],steps,10);
	BezConic([37.0, 2.0], [36, 1], [34.5, 0.5],steps,10);
	BezConic([34.5, 0.5], [33, 0], [32, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([12, 18], [11, 18], [9.5, 18.5],steps,10);
	BezConic([9.5, 18.5], [8, 19], [7.0, 20.0],steps,10);
	BezConic([7.0, 20.0], [6, 21], [5.5, 22.5],steps,10);
	BezConic([5.5, 22.5], [5, 24], [5, 25],steps,10);
	BezConic([5, 37], [5, 39], [5.5, 40.5],steps,10);
	BezConic([5.5, 40.5], [6, 42], [7.0, 43.0],steps,10);
	BezConic([7.0, 43.0], [8, 44], [9.5, 44.5],steps,10);
	BezConic([9.5, 44.5], [11, 45], [12, 45],steps,10);
	BezConic([37, 45], [38, 45], [38, 44],steps,10);
	BezConic([38, 36], [38, 35], [37.5, 35.0],steps,10);
	BezConic([16, 35], [16, 35], [15.5, 34.5],steps,10);
	BezConic([15, 28], [15, 28], [15.5, 27.5],steps,10);
}
}

module Outage_contour00x73(steps=2) {
	difference() {
		union() {
			Outage_contour00x73_skeleton();
			Outage_contour00x73_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x73_subtractive_curves(steps);
	}
}

module Outage_chunk10x73(steps=2) {
	difference() {
		Outage_contour00x73(steps);
		
	}
}

Outage_bbox0x73=[[5, 0], [39, 45]];

module Outage_letter0x73(detail=2) {
	Outage_chunk10x73(steps=detail);
} //end skeleton

module Outage_contour00x74_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[37, 35], [37, 35], [36.5, 34.5], 
		[36, 34], [36, 34], [31.0, 34.0], 
		[26, 34], [26, 34], [25.5, 33.5], 
		[25, 33], [25, 33], [25.0, 17.0], 
		[25, 1], [25, 1], [25.0, 0.5], 
		[25, 0], [24, 0], [19.5, 0.0], 
		[15, 0], [15, 0], [14.5, 0.5], 
		[14, 1], [14, 1], [14.0, 17.0], 
		[14, 33], [14, 33], [13.5, 33.5], 
		[13, 34], [13, 34], [8.5, 34.0], 
		[4, 34], [3, 34], [3.0, 34.5], 
		[3, 35], [3, 35], [3.0, 39.5], 
		[3, 44], [3, 45], [4, 45], 
		[8.5, 45.0], [13, 45], [14.0, 45.0], 
		[15, 45], [19.5, 45.0], [24, 45], 
		[25.0, 45.0], [26, 45], [31.0, 45.0], 
		[36, 45], [36, 45], [36.5, 44.5], 
		[37, 44], [37, 44], [37.0, 39.5], 
		 ]);
}

module Outage_contour00x74_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([36.5, 34.5], [36, 34], [36, 34],steps,10);
	BezConic([25.5, 33.5], [25, 33], [25, 33],steps,10);
	BezConic([15, 0], [15, 0], [14.5, 0.5],steps,10);
	BezConic([14.5, 0.5], [14, 1], [14, 1],steps,10);
	BezConic([14, 33], [14, 33], [13.5, 33.5],steps,10);
	BezConic([13.5, 33.5], [13, 34], [13, 34],steps,10);
	BezConic([3.0, 34.5], [3, 35], [3, 35],steps,10);
	BezConic([36.5, 44.5], [37, 44], [37, 44],steps,10);
}
}

module Outage_contour00x74_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([37, 35], [37, 35], [36.5, 34.5],steps,10);
	BezConic([26, 34], [26, 34], [25.5, 33.5],steps,10);
	BezConic([25, 1], [25, 1], [25.0, 0.5],steps,10);
	BezConic([25.0, 0.5], [25, 0], [24, 0],steps,10);
	BezConic([4, 34], [3, 34], [3.0, 34.5],steps,10);
	BezConic([3, 44], [3, 45], [4, 45],steps,10);
	BezConic([36, 45], [36, 45], [36.5, 44.5],steps,10);
}
}

module Outage_contour00x74(steps=2) {
	difference() {
		union() {
			Outage_contour00x74_skeleton();
			Outage_contour00x74_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x74_subtractive_curves(steps);
	}
}

module Outage_chunk10x74(steps=2) {
	difference() {
		Outage_contour00x74(steps);
		
	}
}

Outage_bbox0x74=[[3, 0], [37, 45]];

module Outage_letter0x74(detail=2) {
	Outage_chunk10x74(steps=detail);
} //end skeleton

module Outage_contour00x75_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[41, 45], [42, 45], [42.5, 44.5], 
		[43, 44], [43, 44], [43.0, 25.5], 
		[43, 7], [43, 6], [42.0, 4.5], 
		[41, 3], [40.0, 2.0], [39, 1], 
		[38.0, 0.5], [37, 0], [35, 0], 
		[24.0, 0.0], [13, 0], [11, 0], 
		[9.5, 0.5], [8, 1], [7.0, 2.0], 
		[6, 3], [5.5, 4.5], [5, 6], 
		[5, 7], [5.0, 25.5], [5, 44], 
		[5, 45], [6, 45], [10.5, 45.0], 
		[15, 45], [16, 45], [16, 44], 
		[16.0, 28.0], [16, 12], [16, 12], 
		[16.5, 11.5], [17, 11], [18, 11], 
		[24.0, 11.0], [30, 11], [31, 11], 
		[31.0, 11.5], [31, 12], [31, 12], 
		[31.0, 28.0], [31, 44], [31, 44], 
		[31.5, 44.5], [32, 45], [33, 45], 
		[37.0, 45.0], [41, 45], [41.0, 45.0], 
		 ]);
}

module Outage_contour00x75_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([42.5, 44.5], [43, 44], [43, 44],steps,10);
	BezConic([16.5, 11.5], [17, 11], [18, 11],steps,10);
	BezConic([30, 11], [31, 11], [31.0, 11.5],steps,10);
	BezConic([31.0, 11.5], [31, 12], [31, 12],steps,10);
	BezConic([31, 44], [31, 44], [31.5, 44.5],steps,10);
}
}

module Outage_contour00x75_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([41, 45], [42, 45], [42.5, 44.5],steps,10);
	BezConic([43, 7], [43, 6], [42.0, 4.5],steps,10);
	BezConic([42.0, 4.5], [41, 3], [40.0, 2.0],steps,10);
	BezConic([40.0, 2.0], [39, 1], [38.0, 0.5],steps,10);
	BezConic([38.0, 0.5], [37, 0], [35, 0],steps,10);
	BezConic([13, 0], [11, 0], [9.5, 0.5],steps,10);
	BezConic([9.5, 0.5], [8, 1], [7.0, 2.0],steps,10);
	BezConic([7.0, 2.0], [6, 3], [5.5, 4.5],steps,10);
	BezConic([5.5, 4.5], [5, 6], [5, 7],steps,10);
	BezConic([5, 44], [5, 45], [6, 45],steps,10);
	BezConic([15, 45], [16, 45], [16, 44],steps,10);
	BezConic([16, 12], [16, 12], [16.5, 11.5],steps,10);
	BezConic([31.5, 44.5], [32, 45], [33, 45],steps,10);
}
}

module Outage_contour00x75(steps=2) {
	difference() {
		union() {
			Outage_contour00x75_skeleton();
			Outage_contour00x75_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x75_subtractive_curves(steps);
	}
}

module Outage_chunk10x75(steps=2) {
	difference() {
		Outage_contour00x75(steps);
		
	}
}

Outage_bbox0x75=[[5, 0], [43, 45]];

module Outage_letter0x75(detail=2) {
	Outage_chunk10x75(steps=detail);
} //end skeleton

module Outage_contour00x76_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[44, 45], [44, 45], [44.0, 44.5], 
		[44, 44], [44, 44], [37.5, 22.5], 
		[31, 1], [31, 1], [30.5, 0.5], 
		[30, 0], [30, 0], [24.0, 0.0], 
		[18, 0], [17, 0], [16.5, 0.5], 
		[16, 1], [16, 1], [9.5, 22.5], 
		[3, 44], [3, 44], [3.0, 44.5], 
		[3, 45], [4, 45], [8.5, 45.0], 
		[13, 45], [14, 45], [14.5, 44.5], 
		[15, 44], [15, 44], [19.5, 28.0], 
		[24, 12], [28.0, 28.0], [32, 44], 
		[33, 44], [33.0, 44.5], [33, 45], 
		[34, 45], [39.0, 45.0], [44, 45], 
		[44.0, 45.0], ]);
}

module Outage_contour00x76_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([44.0, 44.5], [44, 44], [44, 44],steps,10);
	BezConic([30.5, 0.5], [30, 0], [30, 0],steps,10);
	BezConic([16.5, 0.5], [16, 1], [16, 1],steps,10);
	BezConic([3, 44], [3, 44], [3.0, 44.5],steps,10);
	BezConic([14.5, 44.5], [15, 44], [15, 44],steps,10);
	BezConic([32, 44], [33, 44], [33.0, 44.5],steps,10);
}
}

module Outage_contour00x76_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([44, 45], [44, 45], [44.0, 44.5],steps,10);
	BezConic([31, 1], [31, 1], [30.5, 0.5],steps,10);
	BezConic([18, 0], [17, 0], [16.5, 0.5],steps,10);
	BezConic([3.0, 44.5], [3, 45], [4, 45],steps,10);
	BezConic([13, 45], [14, 45], [14.5, 44.5],steps,10);
	BezConic([33.0, 44.5], [33, 45], [34, 45],steps,10);
}
}

module Outage_contour00x76(steps=2) {
	difference() {
		union() {
			Outage_contour00x76_skeleton();
			Outage_contour00x76_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x76_subtractive_curves(steps);
	}
}

module Outage_chunk10x76(steps=2) {
	difference() {
		Outage_contour00x76(steps);
		
	}
}

Outage_bbox0x76=[[3, 0], [44, 45]];

module Outage_letter0x76(detail=2) {
	Outage_chunk10x76(steps=detail);
} //end skeleton

module Outage_contour00x77_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[63, 45], [64, 45], [64.0, 44.5], 
		[64, 44], [64, 44], [58.0, 22.5], 
		[52, 1], [52, 1], [51.5, 0.5], 
		[51, 0], [50, 0], [50.0, 0.0], 
		[50, 0], [46.5, 0.0], [43, 0], 
		[42.5, 0.0], [42, 0], [42, 0], 
		[41.5, 0.5], [41, 1], [41, 1], 
		[37.0, 16.0], [33, 31], [29.5, 16.0], 
		[26, 1], [26, 1], [25.5, 0.5], 
		[25, 0], [24, 0], [24.0, 0.0], 
		[24, 0], [20.5, 0.0], [17, 0], 
		[16.5, 0.0], [16, 0], [16, 0], 
		[15.5, 0.5], [15, 1], [15, 1], 
		[8.5, 22.5], [2, 44], [2, 44], 
		[2.5, 44.5], [3, 45], [3, 45], 
		[8.0, 45.0], [13, 45], [13, 45], 
		[13.5, 44.5], [14, 44], [14, 44], 
		[17.0, 30.5], [20, 17], [24.0, 30.5], 
		[28, 44], [28, 45], [29, 45], 
		[29.0, 45.0], [29, 45], [33.0, 45.0], 
		[37, 45], [37.5, 45.0], [38, 45], 
		[39, 45], [39, 44], [42.5, 30.5], 
		[46, 17], [49.5, 30.5], [53, 44], 
		[53, 44], [53.5, 44.5], [54, 45], 
		[54, 45], [58.5, 45.0], [63, 45], 
		[63.0, 45.0], ]);
}

module Outage_contour00x77_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([64.0, 44.5], [64, 44], [64, 44],steps,10);
	BezConic([42, 0], [42, 0], [41.5, 0.5],steps,10);
	BezConic([41.5, 0.5], [41, 1], [41, 1],steps,10);
	BezConic([16, 0], [16, 0], [15.5, 0.5],steps,10);
	BezConic([15.5, 0.5], [15, 1], [15, 1],steps,10);
	BezConic([2, 44], [2, 44], [2.5, 44.5],steps,10);
	BezConic([2.5, 44.5], [3, 45], [3, 45],steps,10);
	BezConic([13.5, 44.5], [14, 44], [14, 44],steps,10);
	BezConic([53, 44], [53, 44], [53.5, 44.5],steps,10);
	BezConic([53.5, 44.5], [54, 45], [54, 45],steps,10);
}
}

module Outage_contour00x77_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([63, 45], [64, 45], [64.0, 44.5],steps,10);
	BezConic([52, 1], [52, 1], [51.5, 0.5],steps,10);
	BezConic([51.5, 0.5], [51, 0], [50, 0],steps,10);
	BezConic([26, 1], [26, 1], [25.5, 0.5],steps,10);
	BezConic([25.5, 0.5], [25, 0], [24, 0],steps,10);
	BezConic([13, 45], [13, 45], [13.5, 44.5],steps,10);
	BezConic([28, 44], [28, 45], [29, 45],steps,10);
	BezConic([38, 45], [39, 45], [39, 44],steps,10);
}
}

module Outage_contour00x77(steps=2) {
	difference() {
		union() {
			Outage_contour00x77_skeleton();
			Outage_contour00x77_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x77_additive_curves(steps);
	}
}

module Outage_chunk00x77(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x77(steps);
	}
}

Outage_bbox0x77=[[2, 0], [64, 45]];

module Outage_letter0x77(detail=2) {
	Outage_chunk00x77(steps=detail);
} //end skeleton

module Outage_contour00x78_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[46, 1], [46, 1], [46.0, 0.5], 
		[46, 0], [45, 0], [40.5, 0.0], 
		[36, 0], [35, 0], [34.5, 0.5], 
		[34, 1], [34, 1], [29.0, 7.5], 
		[24, 14], [19.5, 7.5], [15, 1], 
		[15, 1], [14.5, 0.5], [14, 0], 
		[13, 0], [8.5, 0.0], [4, 0], 
		[3, 0], [3.0, 0.5], [3, 1], 
		[3, 1], [10.0, 11.5], [17, 22], 
		[17, 23], [17.0, 23.5], [17, 24], 
		[17, 24], [10.5, 34.0], [4, 44], 
		[4, 44], [4.0, 44.5], [4, 45], 
		[4, 45], [9.0, 45.0], [14, 45], 
		[15, 45], [15.5, 44.5], [16, 44], 
		[16, 44], [20.0, 38.0], [24, 32], 
		[28.5, 38.0], [33, 44], [33, 44], 
		[33.5, 44.5], [34, 45], [35, 45], 
		[39.5, 45.0], [44, 45], [45, 45], 
		[45.0, 44.5], [45, 44], [45, 44], 
		[38.5, 34.0], [32, 24], [32, 24], 
		[32.0, 23.5], [32, 23], [32, 22], 
		[39.0, 11.5], [46, 1], [46.0, 1.0], 
		 ]);
}

module Outage_contour00x78_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([34.5, 0.5], [34, 1], [34, 1],steps,10);
	BezConic([3.0, 0.5], [3, 1], [3, 1],steps,10);
	BezConic([17, 22], [17, 23], [17.0, 23.5],steps,10);
	BezConic([17.0, 23.5], [17, 24], [17, 24],steps,10);
	BezConic([4, 44], [4, 44], [4.0, 44.5],steps,10);
	BezConic([4.0, 44.5], [4, 45], [4, 45],steps,10);
	BezConic([15.5, 44.5], [16, 44], [16, 44],steps,10);
	BezConic([33, 44], [33, 44], [33.5, 44.5],steps,10);
	BezConic([45.0, 44.5], [45, 44], [45, 44],steps,10);
	BezConic([32.0, 23.5], [32, 23], [32, 22],steps,10);
}
}

module Outage_contour00x78_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([46, 1], [46, 1], [46.0, 0.5],steps,10);
	BezConic([46.0, 0.5], [46, 0], [45, 0],steps,10);
	BezConic([36, 0], [35, 0], [34.5, 0.5],steps,10);
	BezConic([15, 1], [15, 1], [14.5, 0.5],steps,10);
	BezConic([14.5, 0.5], [14, 0], [13, 0],steps,10);
	BezConic([4, 0], [3, 0], [3.0, 0.5],steps,10);
	BezConic([14, 45], [15, 45], [15.5, 44.5],steps,10);
	BezConic([33.5, 44.5], [34, 45], [35, 45],steps,10);
	BezConic([44, 45], [45, 45], [45.0, 44.5],steps,10);
	BezConic([32, 24], [32, 24], [32.0, 23.5],steps,10);
}
}

module Outage_contour00x78(steps=2) {
	difference() {
		union() {
			Outage_contour00x78_skeleton();
			Outage_contour00x78_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x78_subtractive_curves(steps);
	}
}

module Outage_chunk10x78(steps=2) {
	difference() {
		Outage_contour00x78(steps);
		
	}
}

Outage_bbox0x78=[[3, 0], [46, 45]];

module Outage_letter0x78(detail=2) {
	Outage_chunk10x78(steps=detail);
} //end skeleton

module Outage_contour00x79_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[43, 45], [43, 45], [43.5, 44.5], 
		[44, 44], [44, 44], [36.5, 31.0], 
		[29, 18], [29, 17], [29.0, 16.5], 
		[29, 16], [29, 15], [29.0, 8.0], 
		[29, 1], [29, 1], [28.5, 0.5], 
		[28, 0], [27, 0], [22.5, 0.0], 
		[18, 0], [18, 0], [17.5, 0.5], 
		[17, 1], [17, 1], [17.0, 8.0], 
		[17, 15], [17, 16], [17.0, 16.5], 
		[17, 17], [17, 18], [9.5, 31.0], 
		[2, 44], [2, 44], [2.0, 44.5], 
		[2, 45], [3, 45], [8.0, 45.0], 
		[13, 45], [13, 45], [13.5, 44.5], 
		[14, 44], [14, 44], [18.5, 35.5], 
		[23, 27], [27.0, 35.5], [31, 44], 
		[32, 44], [32.5, 44.5], [33, 45], 
		[33, 45], [38.0, 45.0], [43, 45], 
		[43.0, 45.0], ]);
}

module Outage_contour00x79_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([43.5, 44.5], [44, 44], [44, 44],steps,10);
	BezConic([29, 18], [29, 17], [29.0, 16.5],steps,10);
	BezConic([29.0, 16.5], [29, 16], [29, 15],steps,10);
	BezConic([18, 0], [18, 0], [17.5, 0.5],steps,10);
	BezConic([17.5, 0.5], [17, 1], [17, 1],steps,10);
	BezConic([17, 15], [17, 16], [17.0, 16.5],steps,10);
	BezConic([17.0, 16.5], [17, 17], [17, 18],steps,10);
	BezConic([2, 44], [2, 44], [2.0, 44.5],steps,10);
	BezConic([13.5, 44.5], [14, 44], [14, 44],steps,10);
	BezConic([31, 44], [32, 44], [32.5, 44.5],steps,10);
	BezConic([32.5, 44.5], [33, 45], [33, 45],steps,10);
}
}

module Outage_contour00x79_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([43, 45], [43, 45], [43.5, 44.5],steps,10);
	BezConic([29, 1], [29, 1], [28.5, 0.5],steps,10);
	BezConic([28.5, 0.5], [28, 0], [27, 0],steps,10);
	BezConic([2.0, 44.5], [2, 45], [3, 45],steps,10);
	BezConic([13, 45], [13, 45], [13.5, 44.5],steps,10);
}
}

module Outage_contour00x79(steps=2) {
	difference() {
		union() {
			Outage_contour00x79_skeleton();
			Outage_contour00x79_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x79_subtractive_curves(steps);
	}
}

module Outage_chunk10x79(steps=2) {
	difference() {
		Outage_contour00x79(steps);
		
	}
}

Outage_bbox0x79=[[2, 0], [44, 45]];

module Outage_letter0x79(detail=2) {
	Outage_chunk10x79(steps=detail);
} //end skeleton

module Outage_contour00x7a_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[39, 36], [39, 35], [39.0, 34.5], 
		[39, 34], [38, 33], [28.0, 21.5], 
		[18, 10], [28.0, 10.0], [38, 10], 
		[39, 10], [39.0, 9.5], [39, 9], 
		[39, 9], [39.0, 5.0], [39, 1], 
		[39, 1], [39.0, 0.5], [39, 0], 
		[38, 0], [22.0, 0.0], [6, 0], 
		[5, 0], [5, 1], [5.0, 5.0], 
		[5, 9], [5, 10], [5.0, 10.5], 
		[5, 11], [6, 11], [16.5, 23.0], 
		[27, 35], [17.0, 35.0], [7, 35], 
		[6, 35], [5.5, 35.0], [5, 35], 
		[5, 36], [5.0, 40.0], [5, 44], 
		[5, 44], [5.5, 44.5], [6, 45], 
		[7, 45], [22.5, 45.0], [38, 45], 
		[39, 45], [39.0, 44.5], [39, 44], 
		[39, 44],[39.0, 40.0], ]);
}

module Outage_contour00x7a_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39, 36], [39, 35], [39.0, 34.5],steps,10);
	BezConic([39.0, 9.5], [39, 9], [39, 9],steps,10);
	BezConic([5, 9], [5, 10], [5.0, 10.5],steps,10);
	BezConic([7, 35], [6, 35], [5.5, 35.0],steps,10);
	BezConic([5, 44], [5, 44], [5.5, 44.5],steps,10);
	BezConic([39.0, 44.5], [39, 44], [39, 44],steps,10);
}
}

module Outage_contour00x7a_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([39.0, 34.5], [39, 34], [38, 33],steps,10);
	BezConic([38, 10], [39, 10], [39.0, 9.5],steps,10);
	BezConic([39, 1], [39, 1], [39.0, 0.5],steps,10);
	BezConic([39.0, 0.5], [39, 0], [38, 0],steps,10);
	BezConic([6, 0], [5, 0], [5, 1],steps,10);
	BezConic([5.0, 10.5], [5, 11], [6, 11],steps,10);
	BezConic([5.5, 35.0], [5, 35], [5, 36],steps,10);
	BezConic([5.5, 44.5], [6, 45], [7, 45],steps,10);
	BezConic([38, 45], [39, 45], [39.0, 44.5],steps,10);
}
}

module Outage_contour00x7a(steps=2) {
	difference() {
		union() {
			Outage_contour00x7a_skeleton();
			Outage_contour00x7a_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x7a_subtractive_curves(steps);
	}
}

module Outage_chunk10x7a(steps=2) {
	difference() {
		Outage_contour00x7a(steps);
		
	}
}

Outage_bbox0x7a=[[5, 0], [39, 45]];

module Outage_letter0x7a(detail=2) {
	Outage_chunk10x7a(steps=detail);
} //end skeleton

module Outage_contour00x7b_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[2, 23], [2, 23], [2.0, 23.5], 
		[2, 24], [2, 24], [3, 24], 
		[3, 24], [3, 25], [3.5, 25.5], 
		[4, 26], [4, 26], [4, 26], 
		[4.5, 26.5], [5, 27], [5, 27], 
		[5.0, 27.5], [5, 28], [6, 28], 
		[6.0, 28.5], [6, 29], [6, 29], 
		[7, 30], [7.0, 31.0], [7, 32], 
		[7, 32], [7.0, 38.5], [7, 45], 
		[7.0, 45.0], [7, 45], [7.0, 45.5], 
		[7, 46], [7.0, 46.5], [7, 47], 
		[7.0, 47.0], [7, 47], [7.0, 48.5], 
		[7, 50], [7.0, 50.5], [7, 51], 
		[7.0, 51.5], [7, 52], [7.0, 52.0], 
		[7, 52], [7, 54], [7.5, 55.5], 
		[8, 57], [9.0, 58.0], [10, 59], 
		[11.5, 59.5], [13, 60], [14, 60], 
		[14.5, 60.0], [15, 60], [15.5, 60.0], 
		[16, 60], [16.5, 60.0], [17, 60], 
		[17.5, 60.0], [18, 60], [18.5, 60.0], 
		[19, 60], [19.5, 60.0], [20, 60], 
		[21.5, 60.0], [23, 60], [23.5, 60.0], 
		[24, 60], [25, 60], [25.0, 59.5], 
		[25, 59], [25, 59], [25.0, 58.0], 
		[25, 57], [25.0, 54.5], [25, 52], 
		[25.0, 51.5], [25, 51], [25, 50], 
		[25.0, 49.5], [25, 49], [24, 49], 
		[23.5, 49.0], [23, 49], [21.0, 49.0], 
		[19, 49], [18, 49], [18.0, 49.0], 
		[18, 49], [18, 48], [18.0, 22.5], 
		[18, -3], [18, -4], [18.0, -4.5], 
		[18, -5], [19, -5], [21.0, -5.0], 
		[23, -5], [23.5, -5.0], [24, -5], 
		[25, -5], [25.0, -5.0], [25, -5], 
		[25, -6], [25.0, -6.5], [25, -7], 
		[25.0, -10.0], [25, -13], [25.0, -13.5], 
		[25, -14], [25, -14], [25.0, -14.5], 
		[25, -15], [24, -15], [23.5, -15.0], 
		[23, -15], [21.5, -15.0], [20, -15], 
		[19.5, -15.0], [19, -15], [18.5, -15.0], 
		[18, -15], [17.5, -15.0], [17, -15], 
		[16.5, -15.0], [16, -15], [15.5, -15.0], 
		[15, -15], [14.5, -15.0], [14, -15], 
		[13, -15], [11.5, -14.5], [10, -14], 
		[9.0, -13.0], [8, -12], [7.5, -10.5], 
		[7, -9], [7, -7], [7.0, -7.0], 
		[7, -7], [7.0, -6.5], [7, -6], 
		[7.0, -5.0], [7, -4], [7.0, -3.0], 
		[7, -2], [7.0, -1.0], [7, 0], 
		[7.0, 0.5], [7, 1], [7.0, 1.5], 
		[7, 2], [7.0, 2.0], [7, 2], 
		[7.0, 2.5], [7, 3], [7.0, 3.5], 
		[7, 4], [7.0, 4.0], [7, 4], 
		[7.0, 9.0], [7, 14], [7, 15], 
		[7.0, 15.5], [7, 16], [7, 16], 
		[6, 17], [6.0, 17.5], [6, 18], 
		[5, 19], [5.0, 19.0], [5, 19], 
		[5.0, 19.0], [5, 19], [5, 19], 
		[4, 20], [4, 20], [4, 20], 
		[4.0, 20.0], [4, 20], [4, 20], 
		[4, 20], [4.0, 20.5], [4, 21], 
		[3, 21], [3, 22], [3, 22], 
		[3.0, 22.0], [3, 22], [3, 22], 
		[3, 22], [3, 22], [2, 23], 
		 ]);
}

module Outage_contour00x7b_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([2, 23], [2, 23], [2.0, 23.5],steps,10);
	BezConic([2.0, 23.5], [2, 24], [2, 24],steps,10);
	BezConic([2, 24], [3, 24], [3, 24],steps,10);
	BezConic([3.5, 25.5], [4, 26], [4, 26],steps,10);
	BezConic([4, 26], [4, 26], [4.5, 26.5],steps,10);
	BezConic([4.5, 26.5], [5, 27], [5, 27],steps,10);
	BezConic([5, 28], [6, 28], [6.0, 28.5],steps,10);
	BezConic([6.0, 28.5], [6, 29], [6, 29],steps,10);
	BezConic([6, 29], [7, 30], [7.0, 31.0],steps,10);
	BezConic([7.0, 31.0], [7, 32], [7, 32],steps,10);
	BezConic([25.0, 59.5], [25, 59], [25, 59],steps,10);
	BezConic([25, 51], [25, 50], [25.0, 49.5],steps,10);
	BezConic([19, 49], [18, 49], [18.0, 49.0],steps,10);
	BezConic([18, -3], [18, -4], [18.0, -4.5],steps,10);
	BezConic([18.0, -4.5], [18, -5], [19, -5],steps,10);
	BezConic([24, -5], [25, -5], [25.0, -5.0],steps,10);
	BezConic([7, 14], [7, 15], [7.0, 15.5],steps,10);
	BezConic([7.0, 15.5], [7, 16], [7, 16],steps,10);
	BezConic([6.0, 17.5], [6, 18], [5, 19],steps,10);
	BezConic([5, 19], [5, 19], [4, 20],steps,10);
	BezConic([4, 20], [4, 20], [4, 20],steps,10);
	BezConic([4, 20], [4, 20], [4, 20],steps,10);
	BezConic([3, 22], [3, 22], [3.0, 22.0],steps,10);
	BezConic([3.0, 22.0], [3, 22], [3, 22],steps,10);
	BezConic([3, 22], [3, 22], [3, 22],steps,10);
	BezConic([3, 22], [2, 23], [2, 23],steps,10);
}
}

module Outage_contour00x7b_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([3, 24], [3, 25], [3.5, 25.5],steps,10);
	BezConic([7, 52], [7, 54], [7.5, 55.5],steps,10);
	BezConic([7.5, 55.5], [8, 57], [9.0, 58.0],steps,10);
	BezConic([9.0, 58.0], [10, 59], [11.5, 59.5],steps,10);
	BezConic([11.5, 59.5], [13, 60], [14, 60],steps,10);
	BezConic([24, 60], [25, 60], [25.0, 59.5],steps,10);
	BezConic([25.0, 49.5], [25, 49], [24, 49],steps,10);
	BezConic([18.0, 49.0], [18, 49], [18, 48],steps,10);
	BezConic([25.0, -5.0], [25, -5], [25, -6],steps,10);
	BezConic([25, -14], [25, -14], [25.0, -14.5],steps,10);
	BezConic([25.0, -14.5], [25, -15], [24, -15],steps,10);
	BezConic([14, -15], [13, -15], [11.5, -14.5],steps,10);
	BezConic([11.5, -14.5], [10, -14], [9.0, -13.0],steps,10);
	BezConic([9.0, -13.0], [8, -12], [7.5, -10.5],steps,10);
	BezConic([7.5, -10.5], [7, -9], [7, -7],steps,10);
	BezConic([7, 16], [6, 17], [6.0, 17.5],steps,10);
	BezConic([4, 21], [3, 21], [3, 22],steps,10);
}
}

module Outage_contour00x7b(steps=2) {
	difference() {
		union() {
			Outage_contour00x7b_skeleton();
			Outage_contour00x7b_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x7b_additive_curves(steps);
	}
}

module Outage_chunk00x7b(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x7b(steps);
	}
}

Outage_bbox0x7b=[[2, -15], [25, 60]];

module Outage_letter0x7b(detail=2) {
	Outage_chunk00x7b(steps=detail);
} //end skeleton

module Outage_contour00x7c_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[16, -6], [16, -7], [15.5, -7.5], 
		[15, -8], [15, -8], [10.5, -8.0], 
		[6, -8], [6, -8], [5.5, -7.5], 
		[5, -7], [5, -6], [5.0, 22.5], 
		[5, 51], [5, 52], [5.5, 52.0], 
		[6, 52], [6, 52], [10.5, 52.0], 
		[15, 52], [15, 52], [15.5, 52.0], 
		[16, 52], [16, 51], [16.0, 22.5], 
		 ]);
}

module Outage_contour00x7c_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([15.5, -7.5], [15, -8], [15, -8],steps,10);
	BezConic([6, -8], [6, -8], [5.5, -7.5],steps,10);
	BezConic([5.5, 52.0], [6, 52], [6, 52],steps,10);
	BezConic([15, 52], [15, 52], [15.5, 52.0],steps,10);
}
}

module Outage_contour00x7c_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([16, -6], [16, -7], [15.5, -7.5],steps,10);
	BezConic([5.5, -7.5], [5, -7], [5, -6],steps,10);
	BezConic([5, 51], [5, 52], [5.5, 52.0],steps,10);
	BezConic([15.5, 52.0], [16, 52], [16, 51],steps,10);
}
}

module Outage_contour00x7c(steps=2) {
	difference() {
		union() {
			Outage_contour00x7c_skeleton();
			Outage_contour00x7c_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x7c_additive_curves(steps);
	}
}

module Outage_chunk00x7c(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x7c(steps);
	}
}

Outage_bbox0x7c=[[5, -8], [16, 52]];

module Outage_letter0x7c(detail=2) {
	Outage_chunk00x7c(steps=detail);
} //end skeleton

module Outage_contour00x7d_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[28, 23], [28, 22], [27, 22], 
		[27, 22], [27, 22], [27, 22], 
		[27.0, 22.0], [27, 22], [27, 22], 
		[27, 21], [26, 21], [26.0, 20.5], 
		[26, 20], [26, 20], [26, 20], 
		[26.0, 20.0], [26, 20], [26, 20], 
		[25, 20], [25, 20], [25.0, 19.5], 
		[25, 19], [25, 19], [25.0, 19.0], 
		[25, 19], [25.0, 19.0], [25, 19], 
		[24, 18], [23.5, 17.5], [23, 17], 
		[23, 16], [23, 16], [23.0, 15.5], 
		[23, 15], [23, 14], [23.0, 9.0], 
		[23, 4], [23.0, 4.0], [23, 4], 
		[23.0, 3.5], [23, 3], [23.0, 2.5], 
		[23, 2], [23.0, 2.0], [23, 2], 
		[23.0, 1.5], [23, 1], [23.0, 0.5], 
		[23, 0], [23.0, -1.0], [23, -2], 
		[23.0, -3.0], [23, -4], [23.0, -5.0], 
		[23, -6], [23.0, -6.5], [23, -7], 
		[23.0, -7.0], [23, -7], [23, -9], 
		[22.5, -10.5], [22, -12], [21.0, -13.0], 
		[20, -14], [18.5, -14.5], [17, -15], 
		[16, -15], [15.5, -15.0], [15, -15], 
		[14.5, -15.0], [14, -15], [13.5, -15.0], 
		[13, -15], [12.5, -15.0], [12, -15], 
		[11.5, -15.0], [11, -15], [10.5, -15.0], 
		[10, -15], [8.5, -15.0], [7, -15], 
		[6.5, -15.0], [6, -15], [5, -15], 
		[4.5, -14.5], [4, -14], [4, -14], 
		[4.0, -13.5], [4, -13], [4.0, -10.0], 
		[4, -7], [4.0, -6.5], [4, -6], 
		[4, -5], [4.5, -5.0], [5, -5], 
		[6, -5], [6.5, -5.0], [7, -5], 
		[9.0, -5.0], [11, -5], [12, -5], 
		[12.0, -4.5], [12, -4], [12, -3], 
		[12.0, 22.5], [12, 48], [12, 49], 
		[12.0, 49.0], [12, 49], [11, 49], 
		[9.0, 49.0], [7, 49], [6.5, 49.0], 
		[6, 49], [5, 49], [4.5, 49.5], 
		[4, 50], [4, 51], [4.0, 51.5], 
		[4, 52], [4.0, 54.5], [4, 57], 
		[4.0, 58.0], [4, 59], [4, 59], 
		[4.5, 59.5], [5, 60], [6, 60], 
		[6.5, 60.0], [7, 60], [8.5, 60.0], 
		[10, 60], [10.5, 60.0], [11, 60], 
		[11.5, 60.0], [12, 60], [12.5, 60.0], 
		[13, 60], [13.5, 60.0], [14, 60], 
		[14.5, 60.0], [15, 60], [15.5, 60.0], 
		[16, 60], [17, 60], [18.5, 59.5], 
		[20, 59], [21.0, 58.0], [22, 57], 
		[22.5, 55.5], [23, 54], [23, 52], 
		[23.0, 52.0], [23, 52], [23.0, 51.5], 
		[23, 51], [23.0, 50.5], [23, 50], 
		[23.0, 48.5], [23, 47], [23.0, 47.0], 
		[23, 47], [23.0, 46.5], [23, 46], 
		[23.0, 45.5], [23, 45], [23.0, 45.0], 
		[23, 45], [23.0, 38.5], [23, 32], 
		[23, 32], [23.0, 31.0], [23, 30], 
		[24, 29], [24, 29], [24.5, 28.5], 
		[25, 28], [25, 28], [25.0, 27.5], 
		[25, 27], [25, 27], [25.5, 26.5], 
		[26, 26], [26, 26], [26, 26], 
		[26.5, 25.5], [27, 25], [27, 24], 
		[27, 24], [28, 24], [28, 24], 
		[28.0, 23.5],[28, 23], ]);
}

module Outage_contour00x7d_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([27, 22], [27, 22], [27, 22],steps,10);
	BezConic([27, 22], [27, 22], [27.0, 22.0],steps,10);
	BezConic([27.0, 22.0], [27, 22], [27, 22],steps,10);
	BezConic([26, 20], [26, 20], [26, 20],steps,10);
	BezConic([26, 20], [26, 20], [25, 20],steps,10);
	BezConic([25.0, 19.5], [25, 19], [25, 19],steps,10);
	BezConic([25, 19], [24, 18], [23.5, 17.5],steps,10);
	BezConic([23.5, 17.5], [23, 17], [23, 16],steps,10);
	BezConic([23.0, 15.5], [23, 15], [23, 14],steps,10);
	BezConic([4.5, -14.5], [4, -14], [4, -14],steps,10);
	BezConic([4.5, -5.0], [5, -5], [6, -5],steps,10);
	BezConic([11, -5], [12, -5], [12.0, -4.5],steps,10);
	BezConic([12.0, -4.5], [12, -4], [12, -3],steps,10);
	BezConic([12, 48], [12, 49], [12.0, 49.0],steps,10);
	BezConic([12.0, 49.0], [12, 49], [11, 49],steps,10);
	BezConic([4, 59], [4, 59], [4.5, 59.5],steps,10);
	BezConic([23.0, 31.0], [23, 30], [24, 29],steps,10);
	BezConic([24.5, 28.5], [25, 28], [25, 28],steps,10);
	BezConic([25.5, 26.5], [26, 26], [26, 26],steps,10);
	BezConic([27, 24], [27, 24], [28, 24],steps,10);
	BezConic([28.0, 23.5], [28, 23], [28, 23],steps,10);
}
}

module Outage_contour00x7d_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([28, 23], [28, 22], [27, 22],steps,10);
	BezConic([27, 22], [27, 21], [26, 21],steps,10);
	BezConic([25, 20], [25, 20], [25.0, 19.5],steps,10);
	BezConic([23, 16], [23, 16], [23.0, 15.5],steps,10);
	BezConic([23, -7], [23, -9], [22.5, -10.5],steps,10);
	BezConic([22.5, -10.5], [22, -12], [21.0, -13.0],steps,10);
	BezConic([21.0, -13.0], [20, -14], [18.5, -14.5],steps,10);
	BezConic([18.5, -14.5], [17, -15], [16, -15],steps,10);
	BezConic([6, -15], [5, -15], [4.5, -14.5],steps,10);
	BezConic([4, -6], [4, -5], [4.5, -5.0],steps,10);
	BezConic([6, 49], [5, 49], [4.5, 49.5],steps,10);
	BezConic([4.5, 49.5], [4, 50], [4, 51],steps,10);
	BezConic([4.5, 59.5], [5, 60], [6, 60],steps,10);
	BezConic([16, 60], [17, 60], [18.5, 59.5],steps,10);
	BezConic([18.5, 59.5], [20, 59], [21.0, 58.0],steps,10);
	BezConic([21.0, 58.0], [22, 57], [22.5, 55.5],steps,10);
	BezConic([22.5, 55.5], [23, 54], [23, 52],steps,10);
	BezConic([23, 32], [23, 32], [23.0, 31.0],steps,10);
	BezConic([24, 29], [24, 29], [24.5, 28.5],steps,10);
	BezConic([25, 27], [25, 27], [25.5, 26.5],steps,10);
	BezConic([26, 26], [26, 26], [26.5, 25.5],steps,10);
	BezConic([26.5, 25.5], [27, 25], [27, 24],steps,10);
	BezConic([28, 24], [28, 24], [28.0, 23.5],steps,10);
}
}

module Outage_contour00x7d(steps=2) {
	difference() {
		union() {
			Outage_contour00x7d_skeleton();
			Outage_contour00x7d_additive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x7d_subtractive_curves(steps);
	}
}

module Outage_chunk10x7d(steps=2) {
	difference() {
		Outage_contour00x7d(steps);
		
	}
}

Outage_bbox0x7d=[[4, -15], [28, 60]];

module Outage_letter0x7d(detail=2) {
	Outage_chunk10x7d(steps=detail);
} //end skeleton

module Outage_contour00x7e_skeleton() {
translate([0,0,-10/2]) 	linear_extrude(height=10) polygon( points=[
		[21, 55], [21, 55], [21, 55], 
		[21.0, 54.0], [21, 53], [21, 52], 
		[20, 52], [19.5, 52.0], [19, 52], 
		[15.0, 50.0], [11, 48], [11, 48], 
		[10, 48], [10, 48], [10, 48], 
		[10, 48], [10, 48], [9, 48], 
		[10, 49], [10.0, 50.0], [10, 51], 
		[6.5, 50.0], [3, 49], [3, 49], 
		[3, 49], [3, 49], [2, 50], 
		[2, 50], [2, 50], [2.0, 51.0], 
		[2, 52], [2, 52], [2.5, 52.5], 
		[3, 53], [3, 53], [3.5, 53.0], 
		[4, 53], [8.0, 55.0], [12, 57], 
		[12, 57], [13, 57], [13.0, 57.0], 
		[13, 57], [13, 57], [13, 57], 
		[14, 56], [14, 56], [13.5, 55.0], 
		[13, 54], [16.5, 54.5], [20, 55], 
		[20, 55], [20.0, 55.0], [20, 55], 
		[20, 55],[20, 55], ]);
}

module Outage_contour00x7e_additive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([21, 55], [21, 55], [21, 55],steps,10);
	BezConic([11, 48], [11, 48], [10, 48],steps,10);
	BezConic([10, 48], [10, 48], [10, 48],steps,10);
	BezConic([10, 48], [10, 48], [10, 48],steps,10);
	BezConic([3, 49], [3, 49], [3, 49],steps,10);
	BezConic([3, 49], [3, 49], [2, 50],steps,10);
	BezConic([2, 50], [2, 50], [2, 50],steps,10);
	BezConic([2, 52], [2, 52], [2.5, 52.5],steps,10);
	BezConic([2.5, 52.5], [3, 53], [3, 53],steps,10);
	BezConic([12, 57], [12, 57], [13, 57],steps,10);
	BezConic([13, 57], [13, 57], [13, 57],steps,10);
	BezConic([13, 57], [14, 56], [14, 56],steps,10);
	BezConic([20, 55], [20, 55], [20.0, 55.0],steps,10);
	BezConic([20.0, 55.0], [20, 55], [20, 55],steps,10);
	BezConic([20, 55], [20, 55], [21, 55],steps,10);
}
}

module Outage_contour00x7e_subtractive_curves(steps=2) {
translate([0,0,-10/2]){ 
	BezConic([21, 53], [21, 52], [20, 52],steps,10);
	BezConic([10, 48], [9, 48], [10, 49],steps,10);
}
}

module Outage_contour00x7e(steps=2) {
	difference() {
		union() {
			Outage_contour00x7e_skeleton();
			Outage_contour00x7e_subtractive_curves(steps);
		}
		scale([1,1,1.1]) Outage_contour00x7e_additive_curves(steps);
	}
}

module Outage_chunk00x7e(steps=2) {
	difference() {
		
		scale([1,1,1.1]) Outage_contour00x7e(steps);
	}
}

Outage_bbox0x7e=[[2, 48], [21, 57]];

module Outage_letter0x7e(detail=2) {
	Outage_chunk00x7e(steps=detail);
} //end skeleton



module Outage(charcode,center=true, steps=2){
    if (charcode == "0x21" || charcode == 33 || charcode=="!"){
        if(center==true){
            translate([-Outage_bbox0x21[1][0]/2,0,0]) Outage_letter0x21(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x21(steps);
        }
    }
    if (charcode == "0x22" || charcode == 34 || charcode=="\""){
        if(center==true){
            translate([-Outage_bbox0x22[1][0]/2,0,0]) Outage_letter0x22(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x22(steps);
        }
    }
    if (charcode == "0x23" || charcode == 35 || charcode=="#"){
        if(center==true){
            translate([-Outage_bbox0x23[1][0]/2,0,0]) Outage_letter0x23(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x23(steps);
        }
    }
    if (charcode == "0x24" || charcode == 36 || charcode=="$"){
        if(center==true){
            translate([-Outage_bbox0x24[1][0]/2,0,0]) Outage_letter0x24(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x24(steps);
        }
    }
    if (charcode == "0x25" || charcode == 37 || charcode=="%"){
        if(center==true){
            translate([-Outage_bbox0x25[1][0]/2,0,0]) Outage_letter0x25(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x25(steps);
        }
    }
    if (charcode == "0x26" || charcode == 38 || charcode=="&"){
        if(center==true){
            translate([-Outage_bbox0x26[1][0]/2,0,0]) Outage_letter0x26(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x26(steps);
        }
    }
    if (charcode == "0x27" || charcode == 39 || charcode=="'"){
        if(center==true){
            translate([-Outage_bbox0x27[1][0]/2,0,0]) Outage_letter0x27(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x27(steps);
        }
    }
    if (charcode == "0x28" || charcode == 40 || charcode=="("){
        if(center==true){
            translate([-Outage_bbox0x28[1][0]/2,0,0]) Outage_letter0x28(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x28(steps);
        }
    }
    if (charcode == "0x29" || charcode == 41 || charcode==")"){
        if(center==true){
            translate([-Outage_bbox0x29[1][0]/2,0,0]) Outage_letter0x29(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x29(steps);
        }
    }
    if (charcode == "0x2a" || charcode == 42 || charcode=="*"){
        if(center==true){
            translate([-Outage_bbox0x2a[1][0]/2,0,0]) Outage_letter0x2a(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x2a(steps);
        }
    }
    if (charcode == "0x2b" || charcode == 43 || charcode=="+"){
        if(center==true){
            translate([-Outage_bbox0x2b[1][0]/2,0,0]) Outage_letter0x2b(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x2b(steps);
        }
    }
    if (charcode == "0x2c" || charcode == 44 || charcode==","){
        if(center==true){
            translate([-Outage_bbox0x2c[1][0]/2,0,0]) Outage_letter0x2c(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x2c(steps);
        }
    }
    if (charcode == "0x2d" || charcode == 45 || charcode=="-"){
        if(center==true){
            translate([-Outage_bbox0x2d[1][0]/2,0,0]) Outage_letter0x2d(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x2d(steps);
        }
    }
    if (charcode == "0x2e" || charcode == 46 || charcode=="."){
        if(center==true){
            translate([-Outage_bbox0x2e[1][0]/2,0,0]) Outage_letter0x2e(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x2e(steps);
        }
    }
    if (charcode == "0x2f" || charcode == 47 || charcode=="/"){
        if(center==true){
            translate([-Outage_bbox0x2f[1][0]/2,0,0]) Outage_letter0x2f(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x2f(steps);
        }
    }
    if (charcode == "0x30" || charcode == 48 || charcode=="0"){
        if(center==true){
            translate([-Outage_bbox0x30[1][0]/2,0,0]) Outage_letter0x30(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x30(steps);
        }
    }
    if (charcode == "0x31" || charcode == 49 || charcode=="1"){
        if(center==true){
            translate([-Outage_bbox0x31[1][0]/2,0,0]) Outage_letter0x31(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x31(steps);
        }
    }
    if (charcode == "0x32" || charcode == 50 || charcode=="2"){
        if(center==true){
            translate([-Outage_bbox0x32[1][0]/2,0,0]) Outage_letter0x32(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x32(steps);
        }
    }
    if (charcode == "0x33" || charcode == 51 || charcode=="3"){
        if(center==true){
            translate([-Outage_bbox0x33[1][0]/2,0,0]) Outage_letter0x33(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x33(steps);
        }
    }
    if (charcode == "0x34" || charcode == 52 || charcode=="4"){
        if(center==true){
            translate([-Outage_bbox0x34[1][0]/2,0,0]) Outage_letter0x34(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x34(steps);
        }
    }
    if (charcode == "0x35" || charcode == 53 || charcode=="5"){
        if(center==true){
            translate([-Outage_bbox0x35[1][0]/2,0,0]) Outage_letter0x35(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x35(steps);
        }
    }
    if (charcode == "0x36" || charcode == 54 || charcode=="6"){
        if(center==true){
            translate([-Outage_bbox0x36[1][0]/2,0,0]) Outage_letter0x36(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x36(steps);
        }
    }
    if (charcode == "0x37" || charcode == 55 || charcode=="7"){
        if(center==true){
            translate([-Outage_bbox0x37[1][0]/2,0,0]) Outage_letter0x37(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x37(steps);
        }
    }
    if (charcode == "0x38" || charcode == 56 || charcode=="8"){
        if(center==true){
            translate([-Outage_bbox0x38[1][0]/2,0,0]) Outage_letter0x38(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x38(steps);
        }
    }
    if (charcode == "0x39" || charcode == 57 || charcode=="9"){
        if(center==true){
            translate([-Outage_bbox0x39[1][0]/2,0,0]) Outage_letter0x39(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x39(steps);
        }
    }
    if (charcode == "0x3a" || charcode == 58 || charcode==":"){
        if(center==true){
            translate([-Outage_bbox0x3a[1][0]/2,0,0]) Outage_letter0x3a(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x3a(steps);
        }
    }
    if (charcode == "0x3b" || charcode == 59 || charcode==";"){
        if(center==true){
            translate([-Outage_bbox0x3b[1][0]/2,0,0]) Outage_letter0x3b(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x3b(steps);
        }
    }
    if (charcode == "0x3c" || charcode == 60 || charcode=="<"){
        if(center==true){
            translate([-Outage_bbox0x3c[1][0]/2,0,0]) Outage_letter0x3c(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x3c(steps);
        }
    }
    if (charcode == "0x3d" || charcode == 61 || charcode=="="){
        if(center==true){
            translate([-Outage_bbox0x3d[1][0]/2,0,0]) Outage_letter0x3d(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x3d(steps);
        }
    }
    if (charcode == "0x3e" || charcode == 62 || charcode==">"){
        if(center==true){
            translate([-Outage_bbox0x3e[1][0]/2,0,0]) Outage_letter0x3e(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x3e(steps);
        }
    }
    if (charcode == "0x3f" || charcode == 63 || charcode=="?"){
        if(center==true){
            translate([-Outage_bbox0x3f[1][0]/2,0,0]) Outage_letter0x3f(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x3f(steps);
        }
    }
    if (charcode == "0x40" || charcode == 64 || charcode=="@"){
        if(center==true){
            translate([-Outage_bbox0x40[1][0]/2,0,0]) Outage_letter0x40(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x40(steps);
        }
    }
    if (charcode == "0x41" || charcode == 65 || charcode=="A"){
        if(center==true){
            translate([-Outage_bbox0x41[1][0]/2,0,0]) Outage_letter0x41(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x41(steps);
        }
    }
    if (charcode == "0x42" || charcode == 66 || charcode=="B"){
        if(center==true){
            translate([-Outage_bbox0x42[1][0]/2,0,0]) Outage_letter0x42(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x42(steps);
        }
    }
    if (charcode == "0x43" || charcode == 67 || charcode=="C"){
        if(center==true){
            translate([-Outage_bbox0x43[1][0]/2,0,0]) Outage_letter0x43(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x43(steps);
        }
    }
    if (charcode == "0x44" || charcode == 68 || charcode=="D"){
        if(center==true){
            translate([-Outage_bbox0x44[1][0]/2,0,0]) Outage_letter0x44(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x44(steps);
        }
    }
    if (charcode == "0x45" || charcode == 69 || charcode=="E"){
        if(center==true){
            translate([-Outage_bbox0x45[1][0]/2,0,0]) Outage_letter0x45(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x45(steps);
        }
    }
    if (charcode == "0x46" || charcode == 70 || charcode=="F"){
        if(center==true){
            translate([-Outage_bbox0x46[1][0]/2,0,0]) Outage_letter0x46(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x46(steps);
        }
    }
    if (charcode == "0x47" || charcode == 71 || charcode=="G"){
        if(center==true){
            translate([-Outage_bbox0x47[1][0]/2,0,0]) Outage_letter0x47(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x47(steps);
        }
    }
    if (charcode == "0x48" || charcode == 72 || charcode=="H"){
        if(center==true){
            translate([-Outage_bbox0x48[1][0]/2,0,0]) Outage_letter0x48(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x48(steps);
        }
    }
    if (charcode == "0x49" || charcode == 73 || charcode=="I"){
        if(center==true){
            translate([-Outage_bbox0x49[1][0]/2,0,0]) Outage_letter0x49(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x49(steps);
        }
    }
    if (charcode == "0x4a" || charcode == 74 || charcode=="J"){
        if(center==true){
            translate([-Outage_bbox0x4a[1][0]/2,0,0]) Outage_letter0x4a(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x4a(steps);
        }
    }
    if (charcode == "0x4b" || charcode == 75 || charcode=="K"){
        if(center==true){
            translate([-Outage_bbox0x4b[1][0]/2,0,0]) Outage_letter0x4b(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x4b(steps);
        }
    }
    if (charcode == "0x4c" || charcode == 76 || charcode=="L"){
        if(center==true){
            translate([-Outage_bbox0x4c[1][0]/2,0,0]) Outage_letter0x4c(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x4c(steps);
        }
    }
    if (charcode == "0x4d" || charcode == 77 || charcode=="M"){
        if(center==true){
            translate([-Outage_bbox0x4d[1][0]/2,0,0]) Outage_letter0x4d(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x4d(steps);
        }
    }
    if (charcode == "0x4e" || charcode == 78 || charcode=="N"){
        if(center==true){
            translate([-Outage_bbox0x4e[1][0]/2,0,0]) Outage_letter0x4e(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x4e(steps);
        }
    }
    if (charcode == "0x4f" || charcode == 79 || charcode=="O"){
        if(center==true){
            translate([-Outage_bbox0x4f[1][0]/2,0,0]) Outage_letter0x4f(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x4f(steps);
        }
    }
    if (charcode == "0x50" || charcode == 80 || charcode=="P"){
        if(center==true){
            translate([-Outage_bbox0x50[1][0]/2,0,0]) Outage_letter0x50(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x50(steps);
        }
    }
    if (charcode == "0x51" || charcode == 81 || charcode=="Q"){
        if(center==true){
            translate([-Outage_bbox0x51[1][0]/2,0,0]) Outage_letter0x51(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x51(steps);
        }
    }
    if (charcode == "0x52" || charcode == 82 || charcode=="R"){
        if(center==true){
            translate([-Outage_bbox0x52[1][0]/2,0,0]) Outage_letter0x52(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x52(steps);
        }
    }
    if (charcode == "0x53" || charcode == 83 || charcode=="S"){
        if(center==true){
            translate([-Outage_bbox0x53[1][0]/2,0,0]) Outage_letter0x53(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x53(steps);
        }
    }
    if (charcode == "0x54" || charcode == 84 || charcode=="T"){
        if(center==true){
            translate([-Outage_bbox0x54[1][0]/2,0,0]) Outage_letter0x54(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x54(steps);
        }
    }
    if (charcode == "0x55" || charcode == 85 || charcode=="U"){
        if(center==true){
            translate([-Outage_bbox0x55[1][0]/2,0,0]) Outage_letter0x55(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x55(steps);
        }
    }
    if (charcode == "0x56" || charcode == 86 || charcode=="V"){
        if(center==true){
            translate([-Outage_bbox0x56[1][0]/2,0,0]) Outage_letter0x56(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x56(steps);
        }
    }
    if (charcode == "0x57" || charcode == 87 || charcode=="W"){
        if(center==true){
            translate([-Outage_bbox0x57[1][0]/2,0,0]) Outage_letter0x57(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x57(steps);
        }
    }
    if (charcode == "0x58" || charcode == 88 || charcode=="X"){
        if(center==true){
            translate([-Outage_bbox0x58[1][0]/2,0,0]) Outage_letter0x58(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x58(steps);
        }
    }
    if (charcode == "0x59" || charcode == 89 || charcode=="Y"){
        if(center==true){
            translate([-Outage_bbox0x59[1][0]/2,0,0]) Outage_letter0x59(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x59(steps);
        }
    }
    if (charcode == "0x5a" || charcode == 90 || charcode=="Z"){
        if(center==true){
            translate([-Outage_bbox0x5a[1][0]/2,0,0]) Outage_letter0x5a(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x5a(steps);
        }
    }
    if (charcode == "0x5b" || charcode == 91 || charcode=="["){
        if(center==true){
            translate([-Outage_bbox0x5b[1][0]/2,0,0]) Outage_letter0x5b(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x5b(steps);
        }
    }
    if (charcode == "0x5c" || charcode == 92 || charcode=="\\"){
        if(center==true){
            translate([-Outage_bbox0x5c[1][0]/2,0,0]) Outage_letter0x5c(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x5c(steps);
        }
    }
    if (charcode == "0x5d" || charcode == 93 || charcode=="]"){
        if(center==true){
            translate([-Outage_bbox0x5d[1][0]/2,0,0]) Outage_letter0x5d(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x5d(steps);
        }
    }
    if (charcode == "0x5e" || charcode == 94 || charcode=="^"){
        if(center==true){
            translate([-Outage_bbox0x5e[1][0]/2,0,0]) Outage_letter0x5e(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x5e(steps);
        }
    }
    if (charcode == "0x5f" || charcode == 95 || charcode=="_"){
        if(center==true){
            translate([-Outage_bbox0x5f[1][0]/2,0,0]) Outage_letter0x5f(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x5f(steps);
        }
    }
    if (charcode == "0x60" || charcode == 96 || charcode=="`"){
        if(center==true){
            translate([-Outage_bbox0x60[1][0]/2,0,0]) Outage_letter0x60(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x60(steps);
        }
    }
    if (charcode == "0x61" || charcode == 97 || charcode=="a"){
        if(center==true){
            translate([-Outage_bbox0x61[1][0]/2,0,0]) Outage_letter0x61(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x61(steps);
        }
    }
    if (charcode == "0x62" || charcode == 98 || charcode=="b"){
        if(center==true){
            translate([-Outage_bbox0x62[1][0]/2,0,0]) Outage_letter0x62(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x62(steps);
        }
    }
    if (charcode == "0x63" || charcode == 99 || charcode=="c"){
        if(center==true){
            translate([-Outage_bbox0x63[1][0]/2,0,0]) Outage_letter0x63(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x63(steps);
        }
    }
    if (charcode == "0x64" || charcode == 100 || charcode=="d"){
        if(center==true){
            translate([-Outage_bbox0x64[1][0]/2,0,0]) Outage_letter0x64(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x64(steps);
        }
    }
    if (charcode == "0x65" || charcode == 101 || charcode=="e"){
        if(center==true){
            translate([-Outage_bbox0x65[1][0]/2,0,0]) Outage_letter0x65(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x65(steps);
        }
    }
    if (charcode == "0x66" || charcode == 102 || charcode=="f"){
        if(center==true){
            translate([-Outage_bbox0x66[1][0]/2,0,0]) Outage_letter0x66(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x66(steps);
        }
    }
    if (charcode == "0x67" || charcode == 103 || charcode=="g"){
        if(center==true){
            translate([-Outage_bbox0x67[1][0]/2,0,0]) Outage_letter0x67(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x67(steps);
        }
    }
    if (charcode == "0x68" || charcode == 104 || charcode=="h"){
        if(center==true){
            translate([-Outage_bbox0x68[1][0]/2,0,0]) Outage_letter0x68(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x68(steps);
        }
    }
    if (charcode == "0x69" || charcode == 105 || charcode=="i"){
        if(center==true){
            translate([-Outage_bbox0x69[1][0]/2,0,0]) Outage_letter0x69(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x69(steps);
        }
    }
    if (charcode == "0x6a" || charcode == 106 || charcode=="j"){
        if(center==true){
            translate([-Outage_bbox0x6a[1][0]/2,0,0]) Outage_letter0x6a(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x6a(steps);
        }
    }
    if (charcode == "0x6b" || charcode == 107 || charcode=="k"){
        if(center==true){
            translate([-Outage_bbox0x6b[1][0]/2,0,0]) Outage_letter0x6b(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x6b(steps);
        }
    }
    if (charcode == "0x6c" || charcode == 108 || charcode=="l"){
        if(center==true){
            translate([-Outage_bbox0x6c[1][0]/2,0,0]) Outage_letter0x6c(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x6c(steps);
        }
    }
    if (charcode == "0x6d" || charcode == 109 || charcode=="m"){
        if(center==true){
            translate([-Outage_bbox0x6d[1][0]/2,0,0]) Outage_letter0x6d(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x6d(steps);
        }
    }
    if (charcode == "0x6e" || charcode == 110 || charcode=="n"){
        if(center==true){
            translate([-Outage_bbox0x6e[1][0]/2,0,0]) Outage_letter0x6e(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x6e(steps);
        }
    }
    if (charcode == "0x6f" || charcode == 111 || charcode=="o"){
        if(center==true){
            translate([-Outage_bbox0x6f[1][0]/2,0,0]) Outage_letter0x6f(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x6f(steps);
        }
    }
    if (charcode == "0x70" || charcode == 112 || charcode=="p"){
        if(center==true){
            translate([-Outage_bbox0x70[1][0]/2,0,0]) Outage_letter0x70(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x70(steps);
        }
    }
    if (charcode == "0x71" || charcode == 113 || charcode=="q"){
        if(center==true){
            translate([-Outage_bbox0x71[1][0]/2,0,0]) Outage_letter0x71(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x71(steps);
        }
    }
    if (charcode == "0x72" || charcode == 114 || charcode=="r"){
        if(center==true){
            translate([-Outage_bbox0x72[1][0]/2,0,0]) Outage_letter0x72(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x72(steps);
        }
    }
    if (charcode == "0x73" || charcode == 115 || charcode=="s"){
        if(center==true){
            translate([-Outage_bbox0x73[1][0]/2,0,0]) Outage_letter0x73(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x73(steps);
        }
    }
    if (charcode == "0x74" || charcode == 116 || charcode=="t"){
        if(center==true){
            translate([-Outage_bbox0x74[1][0]/2,0,0]) Outage_letter0x74(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x74(steps);
        }
    }
    if (charcode == "0x75" || charcode == 117 || charcode=="u"){
        if(center==true){
            translate([-Outage_bbox0x75[1][0]/2,0,0]) Outage_letter0x75(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x75(steps);
        }
    }
    if (charcode == "0x76" || charcode == 118 || charcode=="v"){
        if(center==true){
            translate([-Outage_bbox0x76[1][0]/2,0,0]) Outage_letter0x76(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x76(steps);
        }
    }
    if (charcode == "0x77" || charcode == 119 || charcode=="w"){
        if(center==true){
            translate([-Outage_bbox0x77[1][0]/2,0,0]) Outage_letter0x77(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x77(steps);
        }
    }
    if (charcode == "0x78" || charcode == 120 || charcode=="x"){
        if(center==true){
            translate([-Outage_bbox0x78[1][0]/2,0,0]) Outage_letter0x78(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x78(steps);
        }
    }
    if (charcode == "0x79" || charcode == 121 || charcode=="y"){
        if(center==true){
            translate([-Outage_bbox0x79[1][0]/2,0,0]) Outage_letter0x79(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x79(steps);
        }
    }
    if (charcode == "0x7a" || charcode == 122 || charcode=="z"){
        if(center==true){
            translate([-Outage_bbox0x7a[1][0]/2,0,0]) Outage_letter0x7a(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x7a(steps);
        }
    }
    if (charcode == "0x7b" || charcode == 123 || charcode=="{"){
        if(center==true){
            translate([-Outage_bbox0x7b[1][0]/2,0,0]) Outage_letter0x7b(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x7b(steps);
        }
    }
    if (charcode == "0x7c" || charcode == 124 || charcode=="|"){
        if(center==true){
            translate([-Outage_bbox0x7c[1][0]/2,0,0]) Outage_letter0x7c(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x7c(steps);
        }
    }
    if (charcode == "0x7d" || charcode == 125 || charcode=="}"){
        if(center==true){
            translate([-Outage_bbox0x7d[1][0]/2,0,0]) Outage_letter0x7d(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x7d(steps);
        }
    }
    if (charcode == "0x7e" || charcode == 126 || charcode=="~"){
        if(center==true){
            translate([-Outage_bbox0x7e[1][0]/2,0,0]) Outage_letter0x7e(steps);
        }else{
            translate([0,0,10/2]) Outage_letter0x7e(steps);
        }
    }
}