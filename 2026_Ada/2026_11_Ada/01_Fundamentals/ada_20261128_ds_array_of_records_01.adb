with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Array_Of_Records_01 is

   -------------------------------------------------
   --              RECORD DECLARATION             --
   -------------------------------------------------

   type Student_Record is record
      ID    : Positive;
      Name  : String(1 .. 20);
      Age   : Positive;
      Marks : Float;
   end record;

   -------------------------------------------------
   --             ARRAY DECLARATION                --
   -------------------------------------------------

   type Student_Array is
      array (Positive range <>) of Student_Record;

   Students : Student_Array(1 .. 3) :=
      (
         (101, "Arun                ", 21, 85.5),
         (102, "Bharath              ", 22, 91.0),
         (103, "Charan               ", 20, 78.5)
      );

   -------------------------------------------------
   --            VARIABLE DECLARATION              --
   -------------------------------------------------

   Total_Marks : Float := 0.0;
   Average     : Float := 0.0;
   Highest     : Float := Students(Students'First).Marks;
   Lowest      : Float := Students(Students'First).Marks;

begin

   -------------------------------------------------
   --               PROGRAM HEADER                --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       ADA DATA STRUCTURES          ");
   Put_Line("       ARRAY OF RECORDS             ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              STUDENT DETAILS                --
   -------------------------------------------------

   for Index in Students'Range loop

      Put_Line(
         "Student ID:" &
         Positive'Image(Students(Index).ID)
      );

      Put_Line(
         "Name:" &
         Students(Index).Name
      );

      Put_Line(
         "Age:" &
         Positive'Image(Students(Index).Age)
      );

      Put_Line(
         "Marks:" &
         Float'Image(Students(Index).Marks)
      );

      Put_Line("----------------------------------");

      Total_Marks :=
         Total_Marks + Students(Index).Marks;

      if Students(Index).Marks > Highest then
         Highest := Students(Index).Marks;
      end if;

      if Students(Index).Marks < Lowest then
         Lowest := Students(Index).Marks;
      end if;

   end loop;

   -------------------------------------------------
   --              ARRAY STATISTICS               --
   -------------------------------------------------

   Average :=
      Total_Marks / Float(Students'Length);

   Put_Line("Total Students:" &
      Natural'Image(Students'Length));

   Put_Line("Total Marks:" & Float'Image(Total_Marks));

   Put_Line("Average Marks:" & Float'Image(Average));

   Put_Line("Highest Marks:" & Float'Image(Highest));

   Put_Line("Lowest Marks:" & Float'Image(Lowest));

   -------------------------------------------------
   --               PROGRAM FOOTER                --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Array_Of_Records_01;



----------------------------------------------------
-- Key concepts:

-- - Record: Groups different data types into one logical entity.
-- - Array of records: Stores multiple records under one array name.
-- - Record component access: Students(Index).Marks
-- - Array traversal: for Index in Students'Range loop
-- - Statistics: Calculates total, average, highest, and lowest marks.

-- Important: The Name field has a fixed length of 20 characters. Shorter names are padded with spaces.



----------------------------------------------------
--Output:


----------------------------------------------------
