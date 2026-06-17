proc sql;
create table europeancars as
select * from sashelp.cars where origin = "Europe" ;
quit;

proc print data=europeancars;
run;
