with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Hash_Chaining_01 is

   -------------------------------------------------
   --              NODE DECLARATION               --
   -------------------------------------------------

   Capacity : constant Positive := 5;

   type Node;
   type Node_Access is access Node;

   type Node is record
      Key  : Integer;
      Next : Node_Access;
   end record;

   type Bucket_Array is
      array (0 .. Capacity - 1) of Node_Access;

   Table : Bucket_Array := (others => null);

   -------------------------------------------------
   --                HASH FUNCTION                --
   -------------------------------------------------

   function Hash (Key : Integer) return Natural is
   begin
      return Key mod Capacity;
   end Hash;

   -------------------------------------------------
   --               INSERT OPERATION              --
   -------------------------------------------------

   procedure Insert (Key : Integer) is
      Index   : constant Natural := Hash(Key);
      Current : Node_Access := Table(Index);
   begin
      while Current /= null loop
         if Current.Key = Key then
            Put_Line("Duplicate key ignored.");
            return;
         end if;

         Current := Current.Next;
      end loop;

      Table(Index) :=
         new Node'(Key => Key, Next => Table(Index));
   end Insert;

   -------------------------------------------------
   --               SEARCH OPERATION              --
   -------------------------------------------------

   function Search (Key : Integer) return Boolean is
      Current : Node_Access := Table(Hash(Key));
   begin
      while Current /= null loop
         if Current.Key = Key then
            return True;
         end if;

         Current := Current.Next;
      end loop;

      return False;
   end Search;

   -------------------------------------------------
   --              DISPLAY HASH TABLE             --
   -------------------------------------------------

   procedure Display is
      Current : Node_Access;
   begin
      for Index in Table'Range loop

         Put(
            "Bucket:" & Natural'Image(Index) &
            " | "
         );

         Current := Table(Index);

         while Current /= null loop
            Put(Integer'Image(Current.Key));
            Put(" -> ");

            Current := Current.Next;
         end loop;

         Put_Line("NULL");

      end loop;
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("           HASH CHAINING           ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              INSERT ELEMENTS                --
   -------------------------------------------------

   Insert(10);
   Insert(15);
   Insert(20);
   Insert(25);
   Insert(12);

   -------------------------------------------------
   --              DISPLAY TABLE                  --
   -------------------------------------------------

   Display;

   -------------------------------------------------
   --               SEARCH ELEMENT                --
   -------------------------------------------------

   Put_Line("------------------------------------");

   if Search(20) then
      Put_Line("Key found.");
   else
      Put_Line("Key not found.");
   end if;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Hash_Chaining_01;



----------------------------------------------------
--Output:


----------------------------------------------------
