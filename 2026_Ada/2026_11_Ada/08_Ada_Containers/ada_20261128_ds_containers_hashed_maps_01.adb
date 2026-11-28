with Ada.Text_IO;
with Ada.Containers;
with Ada.Containers.Hashed_Maps;

use Ada.Text_IO;

procedure Ada_20261128_DS_Containers_Hashed_Maps_01 is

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
     Ada.Containers.Hashed_Maps
       (Key_Type        => Integer,
        Element_Type    => Integer,
        Hash            => Hash_Key,
        Equivalent_Keys => Same_Key);

   Data : Maps.Map;

begin

   --------------------------------------------------
   --                PROGRAM HEADER                 --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("            HASHED MAP              ");
   Put_Line("------------------------------------");

   --------------------------------------------------
   --                  INSERTION                    --
   --------------------------------------------------

   Data.Insert(101, 1000);
   Data.Insert(202, 2000);
   Data.Insert(303, 3000);
   Data.Insert(404, 4000);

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

   if Data.Contains(202) then

      Put_Line("Key 202 found");

   end if;

   --------------------------------------------------
   --                   UPDATE                      --
   --------------------------------------------------

   Data.Replace(303, 3500);

   Put_Line("Key 303 updated");

   --------------------------------------------------
   --                  DELETION                     --
   --------------------------------------------------

   Data.Delete(404);

   Put_Line("Key 404 deleted");

   Put_Line(
      "Length:" &
      Ada.Containers.Count_Type'Image(Data.Length)
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Containers_Hashed_Maps_01;



----------------------------------------------------
--Output:


----------------------------------------------------
