
with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Record_01 is

   -------------------------------------------------
   --             RECORD DECLARATION              --
   -------------------------------------------------

   type Student is record
      ID    : Positive;
      Age   : Positive;
      Marks : Natural;
   end record;

   Student_One : Student :=
      (ID => 101,
       Age => 25,
       Marks => 92);

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("          ADA RECORD              ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --                RECORD DISPLAY               --
   -------------------------------------------------

   Put_Line(
      "Student ID:" &
      Positive'Image(Student_One.ID)
   );

   Put_Line(
      "Student Age:" &
      Positive'Image(Student_One.Age)
   );

   Put_Line(
      "Student Marks:" &
      Natural'Image(Student_One.Marks)
   );

   -------------------------------------------------
   --                RECORD UPDATE                --
   -------------------------------------------------

   Student_One.Marks := 96;

   Put_Line("------------------------------------");
   Put_Line("Updated Student Marks:");

   Put_Line(
      Natural'Image(Student_One.Marks)
   );

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Record_01;



----------------------------------------------------
--Output:


----------------------------------------------------
