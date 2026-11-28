with Ada.Text_IO;
with Ada.Containers;
with Ada.Containers.Bounded_Hashed_Maps;

use Ada.Text_IO;

procedure Ada_20261128_DS_Containers_Bounded_Hashed_Maps_01 is

   --------------------------------------------------
   --               HASH FUNCTION                  --
   --------------------------------------------------

   function Hash_Key
     (Key : Integer)
      return Ada.Containers.Hash_Type
   is
   begin
      return Ada.Containers.Hash_Type(Key mod 97);
   end Hash_Key;

   --------------------------------------------------
   --             KEY COMPARISON                    --
   --------------------------------------------------

   function Same_Key
     (Left  : Integer;
      Right : Integer)
      return Boolean
   is
   begin
      return Left = Right;
   end Same_Key;

   --------------------------------------------------
   --             MAP DECLARATION                   --
   --------------------------------------------------

   package Maps is new
     Ada.Containers.Bounded_Hashed_Maps
       (Key_Type        => Integer,
        Element_Type    => Integer,
        Hash            => Hash_Key,
        Equivalent_Keys => Same_Key,
        Capacity        => 10);

   Data : Maps.Map;

begin

   --------------------------------------------------
   --                PROGRAM HEADER                 --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       BOUNDED HASHED MAP           ");
   Put_Line("------------------------------------");

   --------------------------------------------------
   --                  INSERTION                    --
   --------------------------------------------------

   Data.Insert(10, 100);
   Data.Insert(20, 200);
   Data.Insert(30, 300);
   Data.Insert(40, 400);

   --------------------------------------------------
   --                  TRAVERSAL                    --
   --------------------------------------------------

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

      Put_Line("Key 20 exists");

   end if;

   --------------------------------------------------
   --                 MAP STATISTICS                --
   --------------------------------------------------

   Put_Line(
      "Length:" &
      Ada.Containers.Count_Type'Image(Data.Length)
   );

   Put_Line(
      "Capacity:" &
      Ada.Containers.Count_Type'Image(Data.Capacity)
   );

   --------------------------------------------------
   --                  DELETION                     --
   --------------------------------------------------

   Data.Delete(30);

   Put_Line("Key 30 deleted");

   Put_Line("------------------------------------");

end Ada_20261128_DS_Containers_Bounded_Hashed_Maps_01;



----------------------------------------------------
--Output:


----------------------------------------------------
