with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Producer_Consumer_01 is

   -------------------------------------------------
   --              SHARED BUFFER                  --
   -------------------------------------------------

   Capacity : constant := 3;

   type Buffer_Array is
      array (1 .. Capacity) of Integer;

   protected Buffer is

      entry Produce(Value : Integer);

      entry Consume(Value : out Integer);

   private

      Items : Buffer_Array;
      Front : Positive := 1;
      Rear  : Positive := 1;
      Count : Natural := 0;

   end Buffer;

   protected body Buffer is

      entry Produce(Value : Integer)
        when Count < Capacity
      is
      begin

         Items(Rear) := Value;
         Rear := (Rear mod Capacity) + 1;
         Count := Count + 1;

      end Produce;

      entry Consume(Value : out Integer)
        when Count > 0
      is
      begin

         Value := Items(Front);
         Front := (Front mod Capacity) + 1;
         Count := Count - 1;

      end Consume;

   end Buffer;

   -------------------------------------------------
   --              PRODUCER TASK                  --
   -------------------------------------------------

   task Producer;

   task Consumer;

   task body Producer is
   begin

      for Index in 1 .. 5 loop

         Buffer.Produce(Index);

         Put_Line(
            "Producer ->" &
            Integer'Image(Index)
         );

      end loop;

   end Producer;

   -------------------------------------------------
   --              CONSUMER TASK                  --
   -------------------------------------------------

   task body Consumer is

      Value : Integer;

   begin

      for Index in 1 .. 5 loop

         Buffer.Consume(Value);

         Put_Line(
            "Consumer <-" &
            Integer'Image(Value)
         );

      end loop;

   end Consumer;

begin

   Put_Line("------------------------------------");
   Put_Line("        PRODUCER CONSUMER           ");
   Put_Line("------------------------------------");

   null;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Producer_Consumer_01;



----------------------------------------------------
--Output:


----------------------------------------------------
