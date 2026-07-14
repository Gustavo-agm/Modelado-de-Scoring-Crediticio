/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for ORIGINA.DEMOGRAFICOS (external library not shipped
   with the repo). Columns match what the reporte reads: CLIENTE, SEXO,
   ESTADO and the two income components summed into INGRESO_TOTAL.
   Values are synthetic. */
libname ORIGINA (work);

data ORIGINA.DEMOGRAFICOS;
  length CLIENTE 8 ESTADO $16 SEXO $1;
  input CLIENTE ESTADO $ SEXO $ INGRESO_FIJO INGRESO_VARIABLE;
datalines;
1 DISTRITO_FEDERAL M 9000 3000
2 DISTRITO_FEDERAL F 6000 1500
3 MEXICO M 12000 4000
4 DISTRITO_FEDERAL M 15000 6000
5 JALISCO F 8000 2000
6 DISTRITO_FEDERAL F 5000 800
7 MEXICO M 11000 5000
8 JALISCO F 7000 1200
9 MEXICO F 6500 900
10 DISTRITO_FEDERAL M 10000 2500
;
run;
