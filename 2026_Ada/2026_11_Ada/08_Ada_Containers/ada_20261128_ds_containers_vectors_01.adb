with Ada.Text_IO;
with Ada.Containers;
with Ada.Containers.Vectors;

use Ada.Text_IO;

procedure Ada_20261128_DS_Containers_Vectors_01 is

   --------------------------------------------------
   --             VECTOR DECLARATION                --
   --------------------------------------------------

   package Vectors is new
     Ada.Containers.Vectors
       (Index_Type   => Positive,
        Element_Type => Integer);

   Data : Vectors.Vector;

begin

   --------------------------------------------------
   --                PROGRAM HEADER                 --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("          UNBOUNDED VECTOR          ");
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

   for Position in Data.Iterate loop

      Put_Line(
         "Index:" &
         Positive'Image(Vectors.To_Index(Position)) &
         " Value:" &
         Integer'Image(Vectors.Element(Position))
      );

   end loop;

   --------------------------------------------------
   --                   UPDATE                      --
   --------------------------------------------------

   Data.Replace_Element(2, 25);

   Put_Line("Second element updated");

   --------------------------------------------------
   --                  INSERTION                    --
   --------------------------------------------------

   Data.Insert(3, 27);

   Put_Line("Element inserted at index 3");

   --------------------------------------------------
   --                  DELETION                     --
   --------------------------------------------------

   Data.Delete(4);

   Put_Line("Element at index 4 deleted");

   --------------------------------------------------
   --                 VECTOR DETAILS                --
   --------------------------------------------------

   Put_Line(
      "Length:" &
      Ada.Containers.Count_Type'Image(Data.Length)
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Containers_Vectors_01;



----------------------------------------------------
--Output:


----------------------------------------------------
