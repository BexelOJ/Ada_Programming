with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Protected_Queue_01 is

   -------------------------------------------------
   --              QUEUE DECLARATION              --
   -------------------------------------------------

   Capacity : constant := 5;

   type Queue_Array is
      array (1 .. Capacity) of Integer;

   protected Safe_Queue is

      entry Push(Value : Integer);

      entry Pop(Value : out Integer);

      function Is_Empty return Boolean;

      function Is_Full return Boolean;

   private

      Items : Queue_Array;
      Front : Positive := 1;
      Rear  : Positive := 1;
      Count : Natural := 0;

   end Safe_Queue;

   protected body Safe_Queue is

      entry Push(Value : Integer)
        when Count < Capacity
      is
      begin

         Items(Rear) := Value;
         Rear := (Rear mod Capacity) + 1;
         Count := Count + 1;

      end Push;

      entry Pop(Value : out Integer)
        when Count > 0
      is
      begin

         Value := Items(Front);
         Front := (Front mod Capacity) + 1;
         Count := Count - 1;

      end Pop;

      function Is_Empty return Boolean is
      begin
         return Count = 0;
      end Is_Empty;

      function Is_Full return Boolean is
      begin
         return Count = Capacity;
      end Is_Full;

   end Safe_Queue;

   -------------------------------------------------
   --              VARIABLE DECLARATION           --
   -------------------------------------------------

   Value : Integer;

begin

   Put_Line("------------------------------------");
   Put_Line("         PROTECTED QUEUE            ");
   Put_Line("------------------------------------");

   Safe_Queue.Push(100);
   Safe_Queue.Push(200);
   Safe_Queue.Push(300);

   Put_Line(
      "Queue Full:" &
      Boolean'Image(Safe_Queue.Is_Full)
   );

   while not Safe_Queue.Is_Empty loop

      Safe_Queue.Pop(Value);

      Put_Line(
         "Removed:" &
         Integer'Image(Value)
      );

   end loop;

   Put_Line(
      "Queue Empty:" &
      Boolean'Image(Safe_Queue.Is_Empty)
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Protected_Queue_01;



----------------------------------------------------
--Output:


----------------------------------------------------
