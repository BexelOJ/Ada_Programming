
with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Enumeration_01 is

   -------------------------------------------------
   --          ENUMERATION DECLARATION            --
   -------------------------------------------------

   type Day is
      (Monday,
       Tuesday,
       Wednesday,
       Thursday,
       Friday,
       Saturday,
       Sunday);

   Today : Day := Wednesday;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("          ADA ENUMERATION         ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              CURRENT ENUM VALUE             --
   -------------------------------------------------

   Put_Line(
      "Today:" & Day'Image(Today)
   );

   -------------------------------------------------
   --             ENUMERATION TRAVERSAL           --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("Days of the Week:");

   for Current_Day in Day loop
      Put_Line(Day'Image(Current_Day));
   end loop;

   -------------------------------------------------
   --             ENUMERATION ATTRIBUTES          --
   -------------------------------------------------

   Put_Line("------------------------------------");

   Put_Line(
      "First Day:" & Day'Image(Day'First)
   );

   Put_Line(
      "Last Day:" & Day'Image(Day'Last)
   );

   Put_Line(
      "Position:" &
      Natural'Image(Day'Pos(Today))
   );

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Enumeration_01;



----------------------------------------------------
--Output:


----------------------------------------------------
