with Ada.Text_IO;
with Ada.Containers;
with Ada.Containers.Hashed_Sets;

use Ada.Text_IO;

procedure Ada_20261128_DS_Containers_Hashed_Sets_01 is

   --------------------------------------------------
   --               HASH FUNCTION                  --
   --------------------------------------------------

   function Hash_Value
     (Value : Integer)
      return Ada.Containers.Hash_Type
   is
   begin
      return Ada.Containers.Hash_Type(Value mod 97);
   end Hash_Value;

   function Same_Value
     (Left  : Integer;
      Right : Integer)
      return Boolean
   is
   begin
      return Left = Right;
   end Same_Value;

   --------------------------------------------------
   --              SET DECLARATION                 --
   --------------------------------------------------

   package Sets is new
     Ada.Containers.Hashed_Sets
       (Element_Type        => Integer,
        Hash                => Hash_Value,
        Equivalent_Elements => Same_Value);

   Data : Sets.Set;

begin

   --------------------------------------------------
   --                PROGRAM HEADER                 --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("            HASHED SET              ");
   Put_Line("------------------------------------");

   --------------------------------------------------
   --                  INSERTION                    --
   --------------------------------------------------

   Data.Insert(10);
   Data.Insert(20);
   Data.Insert(30);
   Data.Insert(20);
   Data.Insert(40);

   --------------------------------------------------
   --                  TRAVERSAL                    --
   --------------------------------------------------

   Put_Line("Set Elements:");

   for Item of Data loop

      Put_Line(Integer'Image(Item));

   end loop;

   --------------------------------------------------
   --                   SEARCH                      --
   --------------------------------------------------

   if Data.Contains(30) then

      Put_Line("Element 30 exists");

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

end Ada_20261128_DS_Containers_Hashed_Sets_01;



----------------------------------------------------
--Output:


----------------------------------------------------
