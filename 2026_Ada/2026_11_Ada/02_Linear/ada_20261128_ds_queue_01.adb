with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Queue_01 is

   -------------------------------------------------
   --              QUEUE DECLARATION              --
   -------------------------------------------------

   Capacity : constant Positive := 5;

   type Queue_Array is
      array (1 .. Capacity) of Integer;

   Queue : Queue_Array;
   Front : Natural := 0;
   Rear  : Natural := 0;

   -------------------------------------------------
   --              ENQUEUE OPERATION              --
   -------------------------------------------------

   procedure Enqueue (Value : Integer) is
   begin
      if Rear = Capacity then
         Put_Line("Queue is full.");
      else
         if Front = 0 then
            Front := 1;
         end if;

         Rear := Rear + 1;
         Queue(Rear) := Value;
      end if;
   end Enqueue;

   -------------------------------------------------
   --              DEQUEUE OPERATION              --
   -------------------------------------------------

   procedure Dequeue is
   begin
      if Front = 0 then
         Put_Line("Queue is empty.");
      else
         Put_Line(
            "Removed:" & Integer'Image(Queue(Front))
         );

         if Front = Rear then
            Front := 0;
            Rear := 0;
         else
            Front := Front + 1;
         end if;
      end if;
   end Dequeue;

   -------------------------------------------------
   --                DISPLAY QUEUE                --
   -------------------------------------------------

   procedure Display is
   begin
      if Front = 0 then
         Put_Line("Queue is empty.");
         return;
      end if;

      for Index in Front .. Rear loop
         Put(Integer'Image(Queue(Index)));
         Put(" ");
      end loop;

      New_Line;
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       QUEUE - ARRAY BASED         ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              ENQUEUE ELEMENTS               --
   -------------------------------------------------

   Enqueue(10);
   Enqueue(20);
   Enqueue(30);
   Enqueue(40);

   -------------------------------------------------
   --                DISPLAY QUEUE                --
   -------------------------------------------------

   Put_Line("Queue Elements:");
   Display;

   -------------------------------------------------
   --              DEQUEUE ELEMENT                --
   -------------------------------------------------

   Dequeue;

   Put_Line("After DEQUEUE:");
   Display;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Queue_01;



----------------------------------------------------
--Output:


----------------------------------------------------
