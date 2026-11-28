with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Suffix_Array_01 is

   -------------------------------------------------
   --              STRING DECLARATION             --
   -------------------------------------------------

   Text_Value : constant String := "BANANA";

   Size : constant Positive := Text_Value'Length;

   type Integer_Array is array (1 .. Size) of Positive;

   Suffixes : Integer_Array := (1, 2, 3, 4, 5, 6);

   -------------------------------------------------
   --              SUFFIX COMPARISON              --
   -------------------------------------------------

   function Less(A, B : Positive) return Boolean is
   begin

      return Text_Value(A .. Size) <
             Text_Value(B .. Size);

   end Less;

   -------------------------------------------------
   --              SORT SUFFIXES                  --
   -------------------------------------------------

   Temp : Positive;

begin

   Put_Line("------------------------------------");
   Put_Line("           SUFFIX ARRAY             ");
   Put_Line("------------------------------------");

   for I in 1 .. Size - 1 loop

      for J in I + 1 .. Size loop

         if Less(Suffixes(J), Suffixes(I)) then

            Temp := Suffixes(I);
            Suffixes(I) := Suffixes(J);
            Suffixes(J) := Temp;

         end if;

      end loop;

   end loop;

   -------------------------------------------------
   --              DISPLAY RESULTS                --
   -------------------------------------------------

   for Index in Suffixes'Range loop

      Put(
         Positive'Image(Suffixes(Index)) &
         " : "
      );

      Put_Line(
         Text_Value(Suffixes(Index) .. Size)
      );

   end loop;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Suffix_Array_01;



----------------------------------------------------
--Output:


----------------------------------------------------
