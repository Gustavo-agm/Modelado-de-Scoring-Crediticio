/* cap input rows for the captured run */
options obs=100;

/* ------------------------------------------------------------------ *
 * Mock stand-ins for the ORIGINA libname tables the script reads.
 * The originals live in an external SAS library not shipped with the
 * repo; these small in-memory tables reproduce the column shapes and
 * types the ejercicio expects, so the SQL joins and INTCK age logic
 * run unchanged. Values are synthetic.
 * ------------------------------------------------------------------ */
libname ORIGINA (work);

data ORIGINA.DEMOGRAFICOS;
  length CLIENTE 8 ESTADO $16 SEXO $1 NIVEL_ESTUDIOS $12;
  informat FECHA_NACIMIENTO ddmmyy10.;
  format  FECHA_NACIMIENTO ddmmyy10.;
  input CLIENTE ESTADO $ SEXO $ NIVEL_ESTUDIOS $ INGRESO_FIJO INGRESO_VARIABLE FECHA_NACIMIENTO :ddmmyy10.;
datalines;
1 DISTRITO_FEDERAL M Licenciatura 9000 3000 14/03/1985
2 DISTRITO_FEDERAL F Preparatoria 6000 1500 02/07/1979
3 MEXICO M Licenciatura 12000 4000 21/11/1990
4 DISTRITO_FEDERAL M Posgrado 15000 6000 09/01/1975
5 JALISCO F Licenciatura 8000 2000 30/06/1992
6 DISTRITO_FEDERAL F Preparatoria 5000 800 18/12/1988
7 DISTRITO_FEDERAL M Licenciatura 11000 5000 05/05/1983
8 MEXICO M Secundaria 4000 500 27/09/1970
;
run;

data ORIGINA.NOMBRE;
  length CLIENTE 8 APPATERNO_SOLIC $16 APMATERNO_SOLIC $16 NOMBRE_SOLIC $16;
  input CLIENTE APPATERNO_SOLIC $ APMATERNO_SOLIC $ NOMBRE_SOLIC $;
datalines;
1 Garcia Lopez Gustavo
2 Hernandez Ruiz Maria
3 Martinez Diaz Jorge
4 Sanchez Flores Luis
5 Ramirez Cruz Ana
6 Torres Reyes Sofia
7 Gomez Mendez Pedro
8 Vazquez Silva Carlos
;
run;

data ORIGINA.APROBADAS;
  length CLIENTE 8 ESTATUS $1;
  input CLIENTE ESTATUS $;
datalines;
1 A
2 R
3 A
4 A
5 R
6 A
7 A
8 R
;
run;

data ORIGINA.BURO;
  length CLIENTE 8 BC_SCORE 8;
  input CLIENTE BC_SCORE;
datalines;
1 705
2 640
3 720
4 815
5 0
6 690
7 733
8 -8
;
run;

data ORIGINA.SOLICITUD;
  length CLIENTE 8 MONTO_SOLICITADO 8;
  informat FECHA_SOLICITUD ddmmyy10.;
  format  FECHA_SOLICITUD ddmmyy10.;
  input CLIENTE MONTO_SOLICITADO FECHA_SOLICITUD :ddmmyy10.;
datalines;
1 15000 10/02/2024
2  8000 12/02/2024
3 20000 15/02/2024
4 25000 18/02/2024
5  5000 20/02/2024
6  6000 22/02/2024
7 18000 25/02/2024
8  3000 28/02/2024
;
run;
