with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Hash_Table_01 is

   -------------------------------------------------
   --            HASH TABLE DECLARATION           --
   -------------------------------------------------

   Capacity : constant Positive := 10;

   type Hash_Array is
      array (0 .. Capacity - 1) of Integer;

   Table : Hash_Array := (others => 0);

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
      Index : constant Natural := Hash(Key);
   begin
      Table(Index) := Key;
   end Insert;

   -------------------------------------------------
   --               SEARCH OPERATION              --
   -------------------------------------------------

   function Search (Key : Integer) return Boolean is
      Index : constant Natural := Hash(Key);
   begin
      return Table(Index) = Key;
   end Search;

   -------------------------------------------------
   --              DISPLAY HASH TABLE             --
   -------------------------------------------------

   procedure Display is
   begin
      for Index in Table'Range loop
         Put_Line(
            "Index:" & Natural'Image(Index) &
            " | Value:" & Integer'Image(Table(Index))
         );
      end loop;
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("             HASH TABLE            ");
   Put_Line("               PROGRAM 01           ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              INSERT ELEMENTS                --
   -------------------------------------------------

   Insert(10);
   Insert(21);
   Insert(32);
   Insert(43);

   -------------------------------------------------
   --              DISPLAY TABLE                  --
   -------------------------------------------------

   Display;

   -------------------------------------------------
   --               SEARCH ELEMENT                --
   -------------------------------------------------

   Put_Line("------------------------------------");

   if Search(21) then
      Put_Line("Key found.");
   else
      Put_Line("Key not found.");
   end if;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Hash_Table_01;



----------------------------------------------------
--Output:


----------------------------------------------------
