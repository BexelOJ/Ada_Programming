
with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Unconstrained_Array_01 is

   -------------------------------------------------
   --            ARRAY DECLARATION                --
   -------------------------------------------------

   type Integer_Array is
      array (Positive range <>) of Integer;

   Numbers_One : Integer_Array(1 .. 3) :=
      (10, 20, 30);

   Numbers_Two : Integer_Array(1 .. 5) :=
      (100, 200, 300, 400, 500);

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("        UNCONSTRAINED ARRAY        ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --                FIRST ARRAY                  --
   -------------------------------------------------

   Put_Line("First Array:");

   for Index in Numbers_One'Range loop
      Put_Line(
         "Index:" & Positive'Image(Index) &
         " | Value:" &
         Integer'Image(Numbers_One(Index))
      );
   end loop;

   -------------------------------------------------
   --                SECOND ARRAY                 --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("Second Array:");

   for Index in Numbers_Two'Range loop
      Put_Line(
         "Index:" & Positive'Image(Index) &
         " | Value:" &
         Integer'Image(Numbers_Two(Index))
      );
   end loop;

   -------------------------------------------------
   --                ARRAY BOUNDS                 --
   -------------------------------------------------

   Put_Line("------------------------------------");

   Put_Line(
      "First Array Length:" &
      Positive'Image(Numbers_One'Length)
   );

   Put_Line(
      "Second Array Length:" &
      Positive'Image(Numbers_Two'Length)
   );

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Unconstrained_Array_01;



----------------------------------------------------
--Output:


----------------------------------------------------
