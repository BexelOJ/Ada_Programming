with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Circular_Queue_01 is

   -------------------------------------------------
   --              QUEUE DECLARATION              --
   -------------------------------------------------

   Capacity : constant Positive := 5;

   type Queue_Array is
      array (1 .. Capacity) of Integer;

   Queue : Queue_Array;

   Front : Positive := 1;
   Rear  : Positive := 1;
   Count : Natural := 0;

   -------------------------------------------------
   --              ENQUEUE OPERATION              --
   -------------------------------------------------

   procedure Enqueue (Value : Integer) is
   begin
      if Count = Capacity then
         Put_Line("Circular Queue is full.");
      else
         Queue(Rear) := Value;

         Rear := (Rear mod Capacity) + 1;
         Count := Count + 1;
      end if;
   end Enqueue;

   -------------------------------------------------
   --              DEQUEUE OPERATION              --
   -------------------------------------------------

   procedure Dequeue is
   begin
      if Count = 0 then
         Put_Line("Circular Queue is empty.");
      else
         Put_Line(
            "Removed:" & Integer'Image(Queue(Front))
         );

         Front := (Front mod Capacity) + 1;
         Count := Count - 1;
      end if;
   end Dequeue;

   -------------------------------------------------
   --                DISPLAY QUEUE                --
   -------------------------------------------------

   procedure Display is
      Index : Positive := Front;
   begin
      if Count = 0 then
         Put_Line("Queue is empty.");
         return;
      end if;

      for Position in 1 .. Count loop
         Put(Integer'Image(Queue(Index)));
         Put(" ");

         Index := (Index mod Capacity) + 1;
      end loop;

      New_Line;
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("          CIRCULAR QUEUE           ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              ENQUEUE ELEMENTS               --
   -------------------------------------------------

   Enqueue(10);
   Enqueue(20);
   Enqueue(30);
   Enqueue(40);
   Enqueue(50);

   Display;

   -------------------------------------------------
   --              DEQUEUE ELEMENTS               --
   -------------------------------------------------

   Dequeue;
   Dequeue;

   -------------------------------------------------
   --              REUSE FREE SPACE               --
   -------------------------------------------------

   Enqueue(60);
   Enqueue(70);

   Put_Line("------------------------------------");
   Put_Line("After Circular Reuse:");

   Display;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Circular_Queue_01;



----------------------------------------------------
--Output:


----------------------------------------------------
