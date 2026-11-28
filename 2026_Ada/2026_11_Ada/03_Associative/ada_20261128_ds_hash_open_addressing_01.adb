with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Hash_Open_Addressing_01 is

   -------------------------------------------------
   --            HASH TABLE DECLARATION           --
   -------------------------------------------------

   Capacity : constant Positive := 10;

   type Hash_Array is
      array (0 .. Capacity - 1) of Integer;

   type Boolean_Array is
      array (0 .. Capacity - 1) of Boolean;

   Table    : Hash_Array := (others => 0);
   Occupied : Boolean_Array := (others => False);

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
      Index : Natural := Hash(Key);
   begin
      for Attempt in 1 .. Capacity loop

         if not Occupied(Index) then
            Table(Index) := Key;
            Occupied(Index) := True;

            Put_Line("Key inserted.");
            return;
         end if;

         if Table(Index) = Key then
            Put_Line("Duplicate key ignored.");
            return;
         end if;

         Index := (Index + 1) mod Capacity;

      end loop;

      Put_Line("Hash table is full.");
   end Insert;

   -------------------------------------------------
   --               SEARCH OPERATION              --
   -------------------------------------------------

   function Search (Key : Integer) return Boolean is
      Index : Natural := Hash(Key);
   begin
      for Attempt in 1 .. Capacity loop

         if not Occupied(Index) then
            return False;
         end if;

         if Table(Index) = Key then
            return True;
         end if;

         Index := (Index + 1) mod Capacity;

      end loop;

      return False;
   end Search;

   -------------------------------------------------
   --              DISPLAY HASH TABLE             --
   -------------------------------------------------

   procedure Display is
   begin
      for Index in Table'Range loop

         if Occupied(Index) then
            Put_Line(
               "Index:" & Natural'Image(Index) &
               " | Key:" & Integer'Image(Table(Index))
            );
         else
            Put_Line(
               "Index:" & Natural'Image(Index) &
               " | Empty"
            );
         end if;

      end loop;
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("        HASH OPEN ADDRESSING       ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              INSERT ELEMENTS                --
   -------------------------------------------------

   Insert(10);
   Insert(20);
   Insert(30);
   Insert(15);
   Insert(25);

   -------------------------------------------------
   --              DISPLAY TABLE                  --
   -------------------------------------------------

   Display;

   -------------------------------------------------
   --               SEARCH ELEMENT                --
   -------------------------------------------------

   Put_Line("------------------------------------");

   if Search(30) then
      Put_Line("Key found.");
   else
      Put_Line("Key not found.");
   end if;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Hash_Open_Addressing_01;



----------------------------------------------------
--Output:


----------------------------------------------------
