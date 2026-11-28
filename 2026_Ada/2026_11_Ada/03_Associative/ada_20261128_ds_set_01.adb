with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Set_01 is

   -------------------------------------------------
   --               SET DECLARATION              --
   -------------------------------------------------

   Capacity : constant Positive := 10;

   type Set_Array is
      array (1 .. Capacity) of Integer;

   Set_Data : Set_Array := (others => 0);
   Count    : Natural := 0;

   -------------------------------------------------
   --              MEMBERSHIP TEST                --
   -------------------------------------------------

   function Contains (Value : Integer) return Boolean is
   begin
      for Index in 1 .. Count loop
         if Set_Data(Index) = Value then
            return True;
         end if;
      end loop;

      return False;
   end Contains;

   -------------------------------------------------
   --               INSERT OPERATION              --
   -------------------------------------------------

   procedure Insert (Value : Integer) is
   begin
      if Contains(Value) then
         Put_Line("Duplicate element ignored.");
         return;
      end if;

      if Count = Capacity then
         Put_Line("Set is full.");
         return;
      end if;

      Count := Count + 1;
      Set_Data(Count) := Value;
   end Insert;

   -------------------------------------------------
   --               DELETE OPERATION              --
   -------------------------------------------------

   procedure Delete (Value : Integer) is
   begin
      for Index in 1 .. Count loop

         if Set_Data(Index) = Value then

            for Position in Index .. Count - 1 loop
               Set_Data(Position) :=
                  Set_Data(Position + 1);
            end loop;

            Count := Count - 1;
            Put_Line("Element deleted.");
            return;

         end if;

      end loop;

      Put_Line("Element not found.");
   end Delete;

   -------------------------------------------------
   --                 DISPLAY SET                 --
   -------------------------------------------------

   procedure Display is
   begin
      if Count = 0 then
         Put_Line("Set is empty.");
         return;
      end if;

      for Index in 1 .. Count loop
         Put(Integer'Image(Set_Data(Index)));
         Put(" ");
      end loop;

      New_Line;
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("               SET                 ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              INSERT ELEMENTS                --
   -------------------------------------------------

   Insert(10);
   Insert(20);
   Insert(30);
   Insert(20);
   Insert(40);

   -------------------------------------------------
   --                DISPLAY SET                  --
   -------------------------------------------------

   Put_Line("Set Elements:");
   Display;

   -------------------------------------------------
   --               MEMBERSHIP TEST               --
   -------------------------------------------------

   Put_Line("------------------------------------");

   if Contains(30) then
      Put_Line("30 exists in the set.");
   else
      Put_Line("30 does not exist.");
   end if;

   -------------------------------------------------
   --               DELETE ELEMENT               --
   -------------------------------------------------

   Delete(20);

   Put_Line("After Deletion:");
   Display;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Set_01;



----------------------------------------------------
--Output:


----------------------------------------------------
