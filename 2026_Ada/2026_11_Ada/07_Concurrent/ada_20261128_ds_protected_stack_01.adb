with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Protected_Stack_01 is

   -------------------------------------------------
   --              STACK DECLARATION              --
   -------------------------------------------------

   Capacity : constant := 5;

   type Stack_Array is
      array (1 .. Capacity) of Integer;

   protected Safe_Stack is

      entry Push(Value : Integer);

      entry Pop(Value : out Integer);

      function Length return Natural;

   private

      Items : Stack_Array;
      Top   : Natural := 0;

   end Safe_Stack;

   protected body Safe_Stack is

      entry Push(Value : Integer)
        when Top < Capacity
      is
      begin

         Top := Top + 1;
         Items(Top) := Value;

      end Push;

      entry Pop(Value : out Integer)
        when Top > 0
      is
      begin

         Value := Items(Top);
         Top := Top - 1;

      end Pop;

      function Length return Natural is
      begin
         return Top;
      end Length;

   end Safe_Stack;

   -------------------------------------------------
   --              VARIABLE DECLARATION           --
   -------------------------------------------------

   Value : Integer;

begin

   Put_Line("------------------------------------");
   Put_Line("        PROTECTED STACK             ");
   Put_Line("------------------------------------");

   Safe_Stack.Push(10);
   Safe_Stack.Push(20);
   Safe_Stack.Push(30);

   Put_Line(
      "Stack Size:" &
      Natural'Image(Safe_Stack.Length)
   );

   while Safe_Stack.Length > 0 loop

      Safe_Stack.Pop(Value);

      Put_Line(
         "Popped:" &
         Integer'Image(Value)
      );

   end loop;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Protected_Stack_01;



----------------------------------------------------
--Output:


----------------------------------------------------
