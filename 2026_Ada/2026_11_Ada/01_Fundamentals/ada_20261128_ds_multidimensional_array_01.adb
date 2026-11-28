
with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Multidimensional_Array_01 is

   -------------------------------------------------
   --            ARRAY DECLARATION                --
   -------------------------------------------------

   type Matrix is
      array (1 .. 3, 1 .. 3) of Integer;

   Numbers : Matrix :=
      ((1, 2, 3),
       (4, 5, 6),
       (7, 8, 9));

   Row_Sum : Integer;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       MULTIDIMENSIONAL ARRAY      ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --                MATRIX DISPLAY               --
   -------------------------------------------------

   for Row in Numbers'Range(1) loop

      for Column in Numbers'Range(2) loop

         Put(
            Integer'Image(Numbers(Row, Column))
         );

      end loop;

      New_Line;

   end loop;

   -------------------------------------------------
   --                ROW SUMMATION                --
   -------------------------------------------------

   Put_Line("------------------------------------");

   for Row in Numbers'Range(1) loop

      Row_Sum := 0;

      for Column in Numbers'Range(2) loop
         Row_Sum :=
            Row_Sum + Numbers(Row, Column);
      end loop;

      Put_Line(
         "Row" & Positive'Image(Row) &
         " Sum:" & Integer'Image(Row_Sum)
      );

   end loop;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Multidimensional_Array_01;



----------------------------------------------------
--Output:


----------------------------------------------------
