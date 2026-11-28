with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Concurrent_Queue_01 is

   -------------------------------------------------
   --              QUEUE DECLARATION              --
   -------------------------------------------------

   Capacity : constant := 5;

   type Queue_Array is
      array (1 .. Capacity) of Integer;

   protected Queue is

      entry Enqueue(Value : Integer);

      entry Dequeue(Value : out Integer);

      function Length return Natural;

   private

      Items : Queue_Array;
      Front : Positive := 1;
      Rear  : Positive := 1;
      Used  : Natural := 0;

   end Queue;

   protected body Queue is

      entry Enqueue(Value : Integer)
        when Used < Capacity
      is
      begin

         Items(Rear) := Value;
         Rear := (Rear mod Capacity) + 1;
         Used := Used + 1;

      end Enqueue;

      entry Dequeue(Value : out Integer)
        when Used > 0
      is
      begin

         Value := Items(Front);
         Front := (Front mod Capacity) + 1;
         Used := Used - 1;

      end Dequeue;

      function Length return Natural is
      begin
         return Used;
      end Length;

   end Queue;

   -------------------------------------------------
   --              TASK DECLARATION               --
   -------------------------------------------------

   task Producer;

   task Consumer;

   task body Producer is
   begin

      for Index in 1 .. 5 loop

         Queue.Enqueue(Index * 10);

         Put_Line(
            "Produced:" &
            Integer'Image(Index * 10)
         );

      end loop;

   end Producer;

   task body Consumer is

      Value : Integer;

   begin

      for Index in 1 .. 5 loop

         Queue.Dequeue(Value);

         Put_Line(
            "Consumed:" &
            Integer'Image(Value)
         );

      end loop;

   end Consumer;

begin

   Put_Line("------------------------------------");
   Put_Line("        CONCURRENT QUEUE            ");
   Put_Line("------------------------------------");

   null;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Concurrent_Queue_01;



----------------------------------------------------
--Output:


----------------------------------------------------
