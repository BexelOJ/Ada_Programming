with Ada.Text_IO;
with Ada.Containers;
with Ada.Containers.Bounded_Vectors;

use Ada.Text_IO;

procedure Ada_20261128_DS_Containers_Bounded_Vectors_01 is

   --------------------------------------------------
   --             VECTOR DECLARATION                --
   --------------------------------------------------

   package Vectors is new
     Ada.Containers.Bounded_Vectors
       (Index_Type   => Positive,
        Element_Type => Integer,
        Capacity     => 10);

   Data : Vectors.Vector;

begin

   --------------------------------------------------
   --                PROGRAM HEADER                 --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("          BOUNDED VECTOR            ");
   Put_Line("------------------------------------");

   --------------------------------------------------
   --                  INSERTION                    --
   --------------------------------------------------

   Data.Append(10);
   Data.Append(20);
   Data.Append(30);
   Data.Append(40);
   Data.Append(50);

   --------------------------------------------------
   --                  TRAVERSAL                    --
   --------------------------------------------------

   Put_Line("Vector Elements:");

   for Position in Data.First_Index ..
                   Data.Last_Index
   loop

      Put_Line(
         "Index:" &
         Positive'Image(Position) &
         " Value:" &
         Integer'Image(Data(Position))
      );

   end loop;

   --------------------------------------------------
   --                   UPDATE                      --
   --------------------------------------------------

   Data.Replace_Element(2, 25);

   Put_Line("Second element updated");

   --------------------------------------------------
   --                  DELETION                     --
   --------------------------------------------------

   Data.Delete(3);

   Put_Line("Third element deleted");

   --------------------------------------------------
   --                 VECTOR DETAILS                --
   --------------------------------------------------

   Put_Line(
      "Length:" &
      Ada.Containers.Count_Type'Image(Data.Length)
   );

   Put_Line(
      "Capacity:" &
      Ada.Containers.Count_Type'Image(Data.Capacity)
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Containers_Bounded_Vectors_01;



----------------------------------------------------
--Output:


----------------------------------------------------
