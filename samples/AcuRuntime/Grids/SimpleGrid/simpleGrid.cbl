       IDENTIFICATION DIVISION.
       PROGRAM-ID.  simpleGrid.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       COPY "acucobol.def".

       78  MAX-ROWS                          VALUE 5.
       88  EXIT-PRESSED                      VALUE 10.
       77  WINDOW-HANDLE                     HANDLE OF WINDOW.
       77  CTR                               PIC 99 VALUE 0.

       01 GRID-DATA-TABLE.
         05 FILLER                           PIC X(50)
           VALUE "ID   NAME                DATE             BALANCE".
         05 FILLER                           PIC X(50)
           VALUE "1001 Alice Smith         14/03/2025        1250.00".
         05 FILLER                           PIC X(50)
           VALUE "1002 Bob Jones           02/11/2025         980.50".
         05 FILLER                           PIC X(50)
           VALUE "1003 Carol White         27/06/2023        3400.75".
         05 FILLER                           PIC X(50)
           VALUE "1004 David Brown         09/01/2026         150.00".

       01 GRID-DATA-TBL REDEFINES GRID-DATA-TABLE.
         05 GRID-RECORD OCCURS MAX-ROWS TIMES      PIC X(50).

       SCREEN SECTION.
       01 MAIN-SCREEN.
         03 GRID-1 GRID
               LINE 2.5 COL 2
               SIZE 60 LINES 5
               DATA-COLUMNS        (1, 6, 26, 43)
               DISPLAY-COLUMNS     (1, 8, 30, 47)
               SORT-TYPES          ("9", "X", "D(DMY)", "9")
               HALIGNMENT          ("L", "L", "L", "R")
               COLUMN-DIVIDERS     (1, 1, 1)
               DIVIDER-COLOR       BRIGHT-RED
               CURSOR-COLOR        80
               HEADING-COLOR       144
               CURSOR-FRAME-WIDTH  -1
               USE-TAB
               COLUMN-HEADINGS
               CENTERED-COL-HEADINGS
               TILED-HEADINGS.

       PROCEDURE DIVISION.
           SET EXCEPTION 1 TO SELECT-ALL-SELECTION
           SET EXCEPTION 3 TO COPY-SELECTION
           SET EXCEPTION 22 TO PASTE-SELECTION
           SET EXCEPTION 24 TO CUT-SELECTION
           SET EXCEPTION 26 TO UNDO

           DISPLAY STANDARD GRAPHICAL WINDOW
                   TITLE "SIMPLE GRID"
                   SIZE 62 LINES 12
                   HANDLE WINDOW-HANDLE

           DISPLAY MAIN-SCREEN
           PERFORM LOAD-GRID

           PERFORM WITH TEST AFTER UNTIL EXIT-PRESSED
               ACCEPT MAIN-SCREEN ON EXCEPTION CONTINUE END-ACCEPT
           END-PERFORM.

           GOBACK.

       LOAD-GRID.
           MODIFY GRID-1 MASS-UPDATE = 1
           PERFORM VARYING CTR FROM 1 BY 1 UNTIL CTR > MAX-ROWS
               MODIFY GRID-1 RECORD-TO-ADD = GRID-RECORD(CTR)
           END-PERFORM
           MODIFY GRID-1 MASS-UPDATE = 0
           MODIFY GRID-1 CURSOR-X = 1 CURSOR-Y = 2.
