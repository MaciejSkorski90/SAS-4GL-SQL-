options obs=100; /* cap input rows for the captured run */
/* sample input for the score_data1 / score_data2 tables */
data score_data1;
  input id name $ score1 score2 score3 gender $;
  datalines;
1 Anna 78 82 91 f
2 Bartek 65 70 58 m
3 Celina 90 88 95 f
4 Damian 55 61 49 m
;
run;
data score_data2;
  input id name $ score1 score2 score3 gender $;
  datalines;
1 Anna 78 82 91 f
2 Bartek 60 62 58 m
3 Celina 90 88 95 f
5 Ewa 72 75 80 f
;
run;
