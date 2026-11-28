with Ada.Text_IO;
with Ada.Containers;
with Ada.Containers.Ordered_Sets;

use Ada.Text_IO;

procedure Ada_20261128_DS_Containers_Ordered_Sets_01 is

   --------------------------------------------------
   --              SET DECLARATION                 --
   --------------------------------------------------

   package Sets is new
     Ada.Containers.Ordered_Sets
       (Element_Type => Integer);

   Data : Sets.Set;

begin

   --------------------------------------------------
   --                PROGRAM HEADER                 --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("           ORDERED SET              ");
   Put_Line("------------------------------------");

   --------------------------------------------------
   --                  INSERTION                    --
   --------------------------------------------------

   Data.Insert(50);
   Data.Insert(20);
   Data.Insert(40);
   Data.Insert(10);
   Data.Insert(30);
   Data.Insert(20);

   --------------------------------------------------
   --             ORDERED TRAVERSAL                 --
   --------------------------------------------------

   Put_Line("Set Elements:");

   for Item of Data loop

      Put_Line(Integer'Image(Item));

   end loop;

   --------------------------------------------------
   --                   SEARCH                      --
   --------------------------------------------------

   if Data.Contains(40) then

      Put_Line("Element 40 found");

   end if;

   --------------------------------------------------
   --                  DELETION                     --
   --------------------------------------------------

   Data.Delete(20);

   Put_Line("Element 20 deleted");

   --------------------------------------------------
   --                  SET DETAILS                  --
   --------------------------------------------------

   Put_Line(
      "Length:" &
      Ada.Containers.Count_Type'Image(Data.Length)
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Containers_Ordered_Sets_01;



----------------------------------------------------
--Output:


----------------------------------------------------
