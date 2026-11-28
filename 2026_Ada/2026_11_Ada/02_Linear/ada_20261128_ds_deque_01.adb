with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Deque_01 is

   -------------------------------------------------
   --              DEQUE DECLARATION              --
   -------------------------------------------------

   Capacity : constant Positive := 5;

   type Deque_Array is
      array (1 .. Capacity) of Integer;

   Deque : Deque_Array;

   Front : Natural := 0;
   Rear  : Natural := 0;

   -------------------------------------------------
   --             INSERT AT FRONT                 --
   -------------------------------------------------

   procedure Insert_Front (Value : Integer) is
   begin
      if Rear = Capacity then
         Put_Line("Deque is full.");
         return;
      end if;

      if Front = 0 then
         Front := 1;
         Rear := 1;
      else
         for Index in reverse Front .. Rear loop
            Deque(Index + 1) := Deque(Index);
         end loop;

         Rear := Rear + 1;
      end if;

      Deque(Front) := Value;
   end Insert_Front;

   -------------------------------------------------
   --              INSERT AT REAR                 --
   -------------------------------------------------

   procedure Insert_Rear (Value : Integer) is
   begin
      if Rear = Capacity then
         Put_Line("Deque is full.");
      else
         if Front = 0 then
            Front := 1;
         end if;

         Rear := Rear + 1;
         Deque(Rear) := Value;
      end if;
   end Insert_Rear;

   -------------------------------------------------
   --             DELETE FROM FRONT               --
   -------------------------------------------------

   procedure Delete_Front is
   begin
      if Front = 0 then
         Put_Line("Deque is empty.");
      else
         Put_Line(
            "Removed:" & Integer'Image(Deque(Front))
         );

         if Front = Rear then
            Front := 0;
            Rear := 0;
         else
            for Index in Front .. Rear - 1 loop
               Deque(Index) := Deque(Index + 1);
            end loop;

            Rear := Rear - 1;
         end if;
      end if;
   end Delete_Front;

   -------------------------------------------------
   --              DELETE FROM REAR              --
   -------------------------------------------------

   procedure Delete_Rear is
   begin
      if Front = 0 then
         Put_Line("Deque is empty.");
      else
         Put_Line(
            "Removed:" & Integer'Image(Deque(Rear))
         );

         if Front = Rear then
            Front := 0;
            Rear := 0;
         else
            Rear := Rear - 1;
         end if;
      end if;
   end Delete_Rear;

   -------------------------------------------------
   --                DISPLAY DEQUE                --
   -------------------------------------------------

   procedure Display is
   begin
      if Front = 0 then
         Put_Line("Deque is empty.");
         return;
      end if;

      for Index in Front .. Rear loop
         Put(Integer'Image(Deque(Index)));
         Put(" ");
      end loop;

      New_Line;
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("             DEQUE                 ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              INSERT ELEMENTS                --
   -------------------------------------------------

   Insert_Rear(20);
   Insert_Rear(30);
   Insert_Front(10);
   Insert_Front(5);

   Put_Line("Deque Elements:");
   Display;

   -------------------------------------------------
   --              DELETE ELEMENTS                --
   -------------------------------------------------

   Delete_Front;
   Delete_Rear;

   Put_Line("After Deletion:");
   Display;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Deque_01;



----------------------------------------------------
--Output:


----------------------------------------------------
