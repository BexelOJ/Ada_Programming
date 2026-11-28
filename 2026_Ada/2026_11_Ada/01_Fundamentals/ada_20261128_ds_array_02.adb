
with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Array_02 is

   -------------------------------------------------
   --            ARRAY DECLARATION                --
   -------------------------------------------------

   type Integer_Array is
      array (Positive range <>) of Integer;

   Numbers : Integer_Array(1 .. 5) :=
      (10, 20, 30, 40, 50);

   Reversed : Integer_Array(1 .. 5);

   Search_Value : constant Integer := 30;
   Found        : Boolean := False;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       ADA DATA STRUCTURES          ");
   Put_Line("       PROGRAM 02 - ARRAY OPS      ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --                ARRAY UPDATE                 --
   -------------------------------------------------

   Numbers(3) := 35;

   Put_Line("Updated Array:");

   for Index in Numbers'Range loop
      Put_Line(
         "Index:" & Positive'Image(Index) &
         " | Value:" &
         Integer'Image(Numbers(Index))
      );
   end loop;

   -------------------------------------------------
   --                ARRAY SEARCH                 --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("Searching for:" &
            Integer'Image(Search_Value));

   for Index in Numbers'Range loop
      if Numbers(Index) = Search_Value then
         Found := True;
         Put_Line(
            "Found at index:" &
            Positive'Image(Index)
         );
         exit;
      end if;
   end loop;

   if not Found then
      Put_Line("Value not found.");
   end if;

   -------------------------------------------------
   --               ARRAY REVERSAL                --
   -------------------------------------------------

   for Index in Numbers'Range loop
      Reversed(Index) :=
         Numbers(Numbers'Last - Index + 1);
   end loop;

   Put_Line("------------------------------------");
   Put_Line("Reversed Array:");

   for Index in Reversed'Range loop
      Put_Line(
         "Index:" & Positive'Image(Index) &
         " | Value:" &
         Integer'Image(Reversed(Index))
      );
   end loop;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Array_02;



----------------------------------------------------
--Output:


----------------------------------------------------
