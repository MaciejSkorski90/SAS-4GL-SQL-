/*EXCEPT zwraca wiersze, które wynikają z pierwszego zapytania, ale nie z drugiego zapytania*/
proc sql;
   title 'EXCEPT ALL';
   select * from score_data1
   except all
   select * from score_data2;
quit;

/*INTERSECT zwraca wiersze z pierwszego zapytania, które występują również w drugim*/
proc sql;
   title 'INTERSECT';
   select * from score_data1
   intersect
   select * from score_data2;
quit;
 
/*OUTER UNION łączy wyniki zapytań (union w pionie, outer union w poziomie)*/
proc sql;
   title 'OUTER UNION';
   select * from score_data1
   outer union
   select * from score_data2;
quit;
  
/*nakłada kolumny w tej samej pozycji*/
proc sql;
   title 'OUTER UNION CORR';
   select * from score_data1
   outer union CORR
   select * from score_data2;
quit;

/*match merge*/
proc sort data = score_data1;
by id;
run;

proc sort data = score_data2;
by id;
run;

data match_merge;
merge score_data1 score_data2;
by id;
run;

proc print data=match_merge;
title "match merge";
run;
