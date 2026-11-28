
with Ada.Text_IO;
use Ada.Text_IO;

with Ada.Integer_Text_IO;
use Ada.Integer_Text_IO;

procedure Ada_20261128_DS_Dynamic_Array_01 is

   -------------------------------------------------
   --            ARRAY DECLARATION                --
   -------------------------------------------------

   type Integer_Array is
      array (Positive range <>) of Integer;

   Count : Integer;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("           DYNAMIC ARRAY           ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --               ARRAY SIZE INPUT              --
   -------------------------------------------------

   Put("Enter array size: ");
   Get(Count);

   if Count > 0 then

      -------------------------------------------------
      --          RUNTIME ARRAY ALLOCATION           --
      -------------------------------------------------

      declare

         Numbers : Integer_Array(1 .. Count);

      begin

         -------------------------------------------------
         --             ARRAY INITIALIZATION             --
         -------------------------------------------------

         for Index in Numbers'Range loop
            Numbers(Index) := Index * 10;
         end loop;

         -------------------------------------------------
         --              ARRAY TRAVERSAL                 --
         -------------------------------------------------

         Put_Line("------------------------------------");
         Put_Line("Array Elements:");

         for Index in Numbers'Range loop
            Put_Line(
               "Index:" & Positive'Image(Index) &
               " | Value:" &
               Integer'Image(Numbers(Index))
            );
         end loop;

         -------------------------------------------------
         --              ARRAY INFORMATION               --
         -------------------------------------------------

         Put_Line("------------------------------------");

         Put_Line(
            "Array Length:" &
            Positive'Image(Numbers'Length)
         );

      end;

   else

      Put_Line("Invalid array size.");

   end if;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Dynamic_Array_01;



----------------------------------------------------
--Output:


----------------------------------------------------
