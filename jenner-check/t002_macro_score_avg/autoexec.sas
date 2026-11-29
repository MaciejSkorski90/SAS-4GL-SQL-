options obs=100; /* cap input rows for the captured run */
/* sample input for the script's score_data table */
data score_data;
  input id name $ score1 score2 score3;
  datalines;
1 Anna 78 82 91
2 Bartek 65 70 58
3 Celina 90 88 95
4 Damian 55 61 49
5 Ewa 72 75 80
6 Filip 84 79 88
;
run;
