with Ada.Text_IO;
with Ada.Containers;
with Ada.Containers.Bounded_Ordered_Maps;

use Ada.Text_IO;

procedure Ada_20261128_DS_Containers_Bounded_Ordered_Maps_01 is

   --------------------------------------------------
   --               MAP DECLARATION                --
   --------------------------------------------------

   package Maps is new
     Ada.Containers.Bounded_Ordered_Maps
       (Key_Type     => Integer,
        Element_Type => Integer,
        Capacity     => 10);

   Data : Maps.Map;

begin

   --------------------------------------------------
   --                PROGRAM HEADER                 --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       BOUNDED ORDERED MAP          ");
   Put_Line("------------------------------------");

   --------------------------------------------------
   --                  INSERTION                    --
   --------------------------------------------------

   Data.Insert(30, 300);
   Data.Insert(10, 100);
   Data.Insert(40, 400);
   Data.Insert(20, 200);

   --------------------------------------------------
   --             ORDERED TRAVERSAL                 --
   --------------------------------------------------

   Put_Line("Map Elements:");

   for Position in Data.Iterate loop

      Put_Line(
         "Key:" &
         Integer'Image(Maps.Key(Position)) &
         " Value:" &
         Integer'Image(Maps.Element(Position))
      );

   end loop;

   --------------------------------------------------
   --                   SEARCH                      --
   --------------------------------------------------

   if Data.Contains(20) then

      Put_Line("Key 20 found");

   end if;

   --------------------------------------------------
   --                   UPDATE                      --
   --------------------------------------------------

   Data.Replace(20, 250);

   Put_Line("Key 20 updated");

   --------------------------------------------------
   --                  DELETION                     --
   --------------------------------------------------

   Data.Delete(40);

   Put_Line("Key 40 deleted");

   --------------------------------------------------
   --                 MAP STATISTICS                --
   --------------------------------------------------

   Put_Line(
      "Length:" &
      Ada.Containers.Count_Type'Image(Data.Length)
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Containers_Bounded_Ordered_Maps_01;



----------------------------------------------------
--Output:


----------------------------------------------------
