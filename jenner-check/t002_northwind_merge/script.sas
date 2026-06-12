/* Collecting all Northwind Customer, Order, and Employee data */
/* Source: Third.sas — external file paths replaced with DATALINES */

data NW_CUSTOMER_DATA;
  length CustomerID $10. CompanyName $40. ContactName $40.
         City $25. Region $20. PostalCode $10. Country $20.
         Phone $20. Fax $20.;
  input CustomerID $ CompanyName $ ContactName $ City $ Region $
        PostalCode $ Country $ Phone $ Fax $;
  datalines;
ALFKI AlfredsFutterkiste MariaAnders Berlin Ger 12209 Germany 030-0074321 030-0076545
ANATR AnaTrujillo AnaTrujillo MexicoDF Mex 05021 Mexico 555-4729 555-3745
ANTON AntonioMoreno AntonioMoreno MexicoDF Mex 05023 Mexico 555-3932 .
AROUT AroundtheHorn ThomasHardy London UK WA11DP UK 555-7788 555-6750
BERGS BerglundsSnabbkop ChristinaB Lulea Swe S95822 Sweden 0921-123465 0921-123467
BLAUS BlauerSeeDelikate HannaMoos Mannheim Ger 68306 Germany 0621-08460 0621-08924
BOLID BolidoComidas MartinSommer Madrid Spa 28023 Spain 91-555-2282 91-555-9199
BONAP BonApp LaurenceLebihan Marseille Fra 13008 France 91.24.45.40 91.24.45.41
BOTTM BottomDollarMkts ElizabethLincoln Tsawassen BC T2F8M4 Canada 604-555-4729 604-555-3745
BSBEV BSBeverages VictoriaAshworth London UK EC25NT UK 171-555-1212 .
;
run;

proc sort data=NW_CUSTOMER_DATA;
by CustomerID;
run;

data NW_Order_Data;
  input OrderID CustomerID :$10. EmployeeID OrderDate :mmddyy10.
        RequiredDate :mmddyy10. ShippedDate :mmddyy10.
        ShipVia Freight ShipCountry :$20.;
  format OrderDate mmddyy10. RequiredDate mmddyy10. ShippedDate mmddyy10.;
  datalines;
10248 VINET 5 07/04/1996 08/01/1996 07/16/1996 3 32.38 France
10249 TOMSP 6 07/05/1996 08/16/1996 07/10/1996 1 11.61 Germany
10250 HANAR 4 07/08/1996 08/05/1996 07/12/1996 2 65.83 Brazil
10251 VICTE 3 07/08/1996 08/05/1996 07/15/1996 1 41.34 France
10252 SUPRD 4 07/09/1996 08/06/1996 07/11/1996 2 51.30 Belgium
10253 HANAR 3 07/10/1996 07/24/1996 07/16/1996 2 58.17 Brazil
10254 CHOPS 5 07/11/1996 08/08/1996 07/23/1996 2 22.98 Switzerland
10255 RICSU 9 07/12/1996 08/09/1996 07/15/1996 3 148.33 Switzerland
10256 WELLI 3 07/15/1996 08/12/1996 07/17/1996 2 13.97 Brazil
10257 HILAA 4 07/16/1996 08/13/1996 07/22/1996 3 81.91 Venezuela
10258 ERNSH 1 07/17/1996 08/14/1996 07/23/1996 1 140.51 Austria
10259 CENTC 4 07/18/1996 08/15/1996 07/25/1996 3 3.25 Mexico
10260 OTTIK 4 07/19/1996 08/16/1996 07/29/1996 1 55.09 Germany
10261 QUEDE 4 07/19/1996 08/16/1996 07/30/1996 2 3.05 Brazil
10262 RATTC 8 07/22/1996 08/19/1996 07/25/1996 3 48.29 USA
10263 ERNSH 9 07/23/1996 08/20/1996 07/31/1996 3 146.06 Austria
10264 FOLKO 6 07/24/1996 08/21/1996 08/23/1996 3 3.67 Sweden
10265 BLONP 2 07/25/1996 08/22/1996 08/12/1996 1 55.28 France
10266 WARTH 3 07/26/1996 09/06/1996 . 2 25.73 Finland
10267 FRANK 4 07/29/1996 08/26/1996 08/06/1996 1 208.58 Germany
;
run;

proc sort data=NW_Order_Data;
by CustomerID;
run;

data NW_Employee_Data;
  length LastName $25. FirstName $25. Title $40. City $25.
         Region $20. PostalCode $10. Country $20.;
  input EmployeeID LastName $ FirstName $ HireDate :mmddyy10.
        City $ Region $ PostalCode $ Country $ ReportsTo $;
  format HireDate mmddyy10.;
  datalines;
1 Davolio Nancy 05/01/1992 Seattle WA 98122 USA 2
2 Fuller Andrew 08/14/1992 Tacoma WA 98401 USA .
3 Leverling Janet 04/01/1992 Kirkland WA 98033 USA 2
4 Peacock Margaret 05/03/1993 Redmond WA 98052 USA 2
5 Buchanan Steven 10/17/1993 London . SW18JR UK 2
6 Suyama Michael 10/17/1993 London . EC27JR UK 5
7 King Robert 01/02/1994 London . RG19SP UK 5
8 Callahan Laura 03/05/1994 Seattle WA 98105 USA 2
9 Dodsworth Anne 11/15/1994 London . WG27LT UK 5
;
run;

proc sort data=NW_Employee_Data;
by EmployeeID;
run;

/*Merging the 2 data sets*/
data NW_Information;
MERGE NW_CUSTOMER_DATA NW_Order_Data;
by CustomerID;
run;

proc sort data=NW_Information;
by EmployeeID;
run;

data NW_Shipping_Information;
merge NW_Information NW_Employee_Data;
by EmployeeID;
run;

/*Order without a Shipped date*/
data NW_no_ShippedDate;
set NW_Shipping_Information;
if missing(ShippedDate);
run;

/*Order shipped on or after April 1, 1996*/
data NW_ShipVia_ShippedDate;
set  NW_Shipping_Information;
if Shipvia= 3;
if ShippedDate >= '01-APR-1996'd;
run;

/*Merging into one set*/
data NW_new_datasets;
set NW_no_ShippedDate NW_ShipVia_ShippedDate;
run;

/*Reducing Columns*/
data NW_produced_column;
retain LastName FirstName CompanyName ContactName
Phone OrderID ShippedDate ShipVia;
set NW_new_datasets;
keep LastName FirstName CompanyName ContactName Phone OrderID ShippedDate ShipVia;
run;

proc print data=NW_produced_column;
title "NW Sorted Information";
run;
