with Ada.Text_IO;
with Ada.Containers;
with Ada.Containers.Doubly_Linked_Lists;

use Ada.Text_IO;

procedure Ada_20261128_DS_Containers_Doubly_Linked_Lists_01 is

   --------------------------------------------------
   --             LIST DECLARATION                  --
   --------------------------------------------------

   package Lists is new
     Ada.Containers.Doubly_Linked_Lists
       (Element_Type => Integer);

   Data : Lists.List;

begin

   --------------------------------------------------
   --                PROGRAM HEADER                 --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("        DOUBLY LINKED LIST          ");
   Put_Line("------------------------------------");

   --------------------------------------------------
   --                  INSERTION                    --
   --------------------------------------------------

   Data.Append(20);
   Data.Append(30);
   Data.Prepend(10);
   Data.Append(40);

   --------------------------------------------------
   --             FORWARD TRAVERSAL                 --
   --------------------------------------------------

   Put_Line("Forward Traversal:");

   for Item of Data loop

      Put_Line(Integer'Image(Item));

   end loop;

   --------------------------------------------------
   --            BACKWARD TRAVERSAL                 --
   --------------------------------------------------

   Put_Line("Backward Traversal:");

   declare
      Position : Lists.Cursor := Data.Last;
   begin

      while Position /= Lists.No_Element loop

         Put_Line(
            Integer'Image(Lists.Element(Position))
         );

         Lists.Previous(Position);

      end loop;

   end;

   --------------------------------------------------
   --                  DELETION                     --
   --------------------------------------------------

   Data.Delete_First;
   Data.Delete_Last;

   Put_Line("First and last nodes deleted");

   --------------------------------------------------
   --                 LIST STATISTICS               --
   --------------------------------------------------

   Put_Line(
      "Length:" &
      Ada.Containers.Count_Type'Image(Data.Length)
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Containers_Doubly_Linked_Lists_01;



----------------------------------------------------
--Output:


----------------------------------------------------
