/* cap input rows for the captured run */
options obs=100;

/* small stand-in for SASHELP.SHOES (same columns), so the script reads local rows */
data work.shoes;
    infile datalines dlm='|';
    length Region $25 Product $14 Subsidiary $25;
    input Region $ Product $ Subsidiary $ Stores Sales Inventory Returns;
    format Sales Inventory Returns dollar12.;
    datalines;
Africa|Boot|Addis Ababa|12|29761|191821|769
Africa|Boot|Algiers|21|85545|197355|1771
Africa|Sandal|Cairo|4|9876|24100|210
Africa|Sandal|Nairobi|7|15420|50314|389
Asia|Boot|Bangkok|10|44100|120540|950
Asia|Boot|Seoul|16|62311|140222|1120
Asia|Slipper|Tokyo|9|38990|98100|600
Canada|Boot|Toronto|14|71200|180300|1432
Canada|Slipper|Vancouver|6|21450|60010|275
Pacific|Sandal|Sydney|5|18030|45600|190
;
run;
