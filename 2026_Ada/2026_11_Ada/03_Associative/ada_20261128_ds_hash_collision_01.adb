with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Hash_Collision_01 is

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
      Index : constant Natural := Hash(Key);
   begin
      if Occupied(Index) then
         Put_Line(
            "Collision detected for key:" &
            Integer'Image(Key)
         );

         Put_Line(
            "Occupied index:" &
            Natural'Image(Index)
         );
      else
         Table(Index) := Key;
         Occupied(Index) := True;

         Put_Line(
            "Inserted key:" &
            Integer'Image(Key)
         );
      end if;
   end Insert;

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
   Put_Line("          HASH COLLISION           ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              INSERT ELEMENTS                --
   -------------------------------------------------

   Insert(10);
   Insert(20);
   Insert(15);
   Insert(25);
   Insert(30);

   -------------------------------------------------
   --              DISPLAY TABLE                  --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Display;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Hash_Collision_01;



----------------------------------------------------
--Output:


----------------------------------------------------
