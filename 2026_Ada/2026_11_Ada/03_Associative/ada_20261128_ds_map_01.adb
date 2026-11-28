with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Map_01 is

   -------------------------------------------------
   --               MAP DECLARATION              --
   -------------------------------------------------

   Capacity : constant Positive := 10;

   type Map_Entry is record
      Key   : Integer;
      Value : Integer;
   end record;

   type Map_Array is
      array (1 .. Capacity) of Map_Entry;

   Map_Data : Map_Array;
   Count    : Natural := 0;

   -------------------------------------------------
   --               SEARCH OPERATION              --
   -------------------------------------------------

   function Find (Key : Integer) return Natural is
   begin
      for Index in 1 .. Count loop
         if Map_Data(Index).Key = Key then
            return Index;
         end if;
      end loop;

      return 0;
   end Find;

   -------------------------------------------------
   --               INSERT OPERATION              --
   -------------------------------------------------

   procedure Insert (Key : Integer; Value : Integer) is
      Position : constant Natural := Find(Key);
   begin
      if Position /= 0 then
         Map_Data(Position).Value := Value;
         Put_Line("Existing value updated.");
         return;
      end if;

      if Count = Capacity then
         Put_Line("Map is full.");
         return;
      end if;

      Count := Count + 1;

      Map_Data(Count) :=
         (Key => Key, Value => Value);
   end Insert;

   -------------------------------------------------
   --               SEARCH OPERATION              --
   -------------------------------------------------

   procedure Search (Key : Integer) is
      Position : constant Natural := Find(Key);
   begin
      if Position = 0 then
         Put_Line("Key not found.");
      else
         Put_Line(
            "Value:" &
            Integer'Image(Map_Data(Position).Value)
         );
      end if;
   end Search;

   -------------------------------------------------
   --                DELETE ENTRY                 --
   -------------------------------------------------

   procedure Delete (Key : Integer) is
      Position : constant Natural := Find(Key);
   begin
      if Position = 0 then
         Put_Line("Key not found.");
         return;
      end if;

      for Index in Position .. Count - 1 loop
         Map_Data(Index) := Map_Data(Index + 1);
      end loop;

      Count := Count - 1;
   end Delete;

   -------------------------------------------------
   --                 DISPLAY MAP                 --
   -------------------------------------------------

   procedure Display is
   begin
      for Index in 1 .. Count loop
         Put_Line(
            "Key:" & Integer'Image(Map_Data(Index).Key) &
            " | Value:" &
            Integer'Image(Map_Data(Index).Value)
         );
      end loop;
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("               MAP                 ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              INSERT ELEMENTS                --
   -------------------------------------------------

   Insert(101, 1000);
   Insert(102, 2000);
   Insert(103, 3000);
   Insert(104, 4000);

   -------------------------------------------------
   --                 DISPLAY MAP                 --
   -------------------------------------------------

   Display;

   -------------------------------------------------
   --                SEARCH ENTRY                 --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Search(102);

   -------------------------------------------------
   --                UPDATE ENTRY                 --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Insert(102, 2500);
   Search(102);

   -------------------------------------------------
   --                DELETE ENTRY                --
   -------------------------------------------------

   Delete(103);

   Put_Line("------------------------------------");
   Put_Line("After Deletion:");
   Display;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Map_01;



----------------------------------------------------
--Output:


----------------------------------------------------
