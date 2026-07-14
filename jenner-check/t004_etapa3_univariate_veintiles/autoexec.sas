/* cap input rows for the captured run */
options obs=100;

/* Mock stand-ins for the ORIGINA tables the veintil analysis reads:
   SOLICITUD (CLIENTE, MONTO_SOLICITADO) and FLAG_G_B (CLIENTE, BAD).
   External library, not shipped with the repo; columns/types match.
   Values are synthetic and span the requested ranges. */
libname ORIGINA (work);

data ORIGINA.SOLICITUD;
  length CLIENTE 8 MONTO_SOLICITADO 8;
  input CLIENTE MONTO_SOLICITADO;
datalines;
1 2500
2 4000
3 5500
4 6500
5 7500
6 8500
7 9500
8 12000
9 17000
10 25000
11 3200
12 5800
13 7100
14 9200
15 21000
;
run;

data ORIGINA.FLAG_G_B;
  length CLIENTE 8 BAD 8;
  input CLIENTE BAD;
datalines;
1 1
2 0
3 1
4 0
5 0
6 1
7 0
8 0
9 1
10 0
11 1
12 0
13 0
14 1
15 0
;
run;
