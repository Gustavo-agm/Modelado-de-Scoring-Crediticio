/* Etapa 2, inciso C (Estado): por cada estado, cuantos clientes hay,
   cuantos no pagaron (BAD) y el porcentaje de incumplimiento. La version
   SQL usa INNER JOIN + SUM(BAD)/COUNT; la version SAS hace MERGE por
   CLIENTE y resume con PROC SUMMARY. Codigo tal cual del repo.

   Mock stand-ins para las tablas de ORIGINA (libreria externa, no
   incluida en el repo). Columnas y tipos coinciden con lo que lee el
   ejercicio: DEMOGRAFICOS (CLIENTE, ESTADO) y FLAG_G_B (CLIENTE, BAD).
   Datos sinteticos. */
data DEMOGRAFICOS;
  length CLIENTE 8 ESTADO $16;
  input CLIENTE ESTADO $;
datalines;
1 DISTRITO_FEDERAL
2 DISTRITO_FEDERAL
3 MEXICO
4 DISTRITO_FEDERAL
5 JALISCO
6 DISTRITO_FEDERAL
7 MEXICO
8 JALISCO
9 MEXICO
10 DISTRITO_FEDERAL
;
run;

data FLAG_G_B;
  length CLIENTE 8 BAD 8;
  input CLIENTE BAD;
datalines;
1 0
2 1
3 0
4 0
5 1
6 0
7 1
8 0
9 0
10 1
;
run;

PROC SQL; CREATE TABLE RC_SQL_ESTADO AS
SELECT D.ESTADO,
	   COUNT(D.CLIENTE) AS CLIENTES,
	   SUM(F.BAD) AS BADS,
	   SUM(F.BAD)/COUNT(D.CLIENTE) AS POR_BADS
      FROM DEMOGRAFICOS AS D
INNER JOIN FLAG_G_B AS F
        ON D.CLIENTE = F.CLIENTE
  GROUP BY D.ESTADO;
QUIT;

PROC PRINT DATA = RC_SQL_ESTADO;
RUN;

DATA WORK.TEMPORAL;
MERGE DEMOGRAFICOS (IN=D)
	  FLAG_G_B (IN=F);
KEEP CLIENTE ESTADO BAD;
  BY CLIENTE;
  IF F;
RUN;

PROC SUMMARY DATA = WORK.TEMPORAL NWAY;
	   CLASS ESTADO;
	   VAR CLIENTE BAD;
	   OUTPUT OUT = WORK.RC_SAS_ESTADO (DROP = _TYPE_ _FREQ_)
	   N(CLIENTE) = CLIENTES
	   SUM(BAD) = BADS
	   MEAN(BAD) = POR_BADS;
RUN;

PROC PRINT DATA = WORK.RC_SAS_ESTADO;
RUN;
