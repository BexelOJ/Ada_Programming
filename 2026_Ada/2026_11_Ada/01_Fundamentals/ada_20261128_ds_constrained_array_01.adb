
with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Constrained_Array_01 is

   -------------------------------------------------
   --            ARRAY DECLARATION                --
   -------------------------------------------------

   type Integer_Array is array (1 .. 5) of Integer;

   Numbers : Integer_Array :=
      (10, 20, 30, 40, 50);

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       CONSTRAINED ARRAY           ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --                ARRAY TRAVERSAL              --
   -------------------------------------------------

   for Index in Numbers'Range loop
      Put_Line(
         "Index:" & Positive'Image(Index) &
         " | Value:" &
         Integer'Image(Numbers(Index))
      );
   end loop;

   -------------------------------------------------
   --                ARRAY BOUNDS                 --
   -------------------------------------------------

   Put_Line("------------------------------------");

   Put_Line(
      "First Index:" &
      Positive'Image(Numbers'First)
   );

   Put_Line(
      "Last Index:" &
      Positive'Image(Numbers'Last)
   );

   Put_Line(
      "Array Length:" &
      Positive'Image(Numbers'Length)
   );

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Constrained_Array_01;



----------------------------------------------------
--Output:


----------------------------------------------------
