with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Bounded_Buffer_01 is

   -------------------------------------------------
   --              BUFFER DECLARATION             --
   -------------------------------------------------

   Capacity : constant := 5;

   type Buffer_Array is
      array (1 .. Capacity) of Integer;

   protected Buffer is

      entry Put(Value : Integer);

      entry Get(Value : out Integer);

      function Count return Natural;

   private

      Items : Buffer_Array;
      Front : Positive := 1;
      Rear  : Positive := 1;
      Used  : Natural := 0;

   end Buffer;

   protected body Buffer is

      entry Put(Value : Integer)
        when Used < Capacity
      is
      begin

         Items(Rear) := Value;

         Rear := (Rear mod Capacity) + 1;
         Used := Used + 1;

      end Put;

      entry Get(Value : out Integer)
        when Used > 0
      is
      begin

         Value := Items(Front);

         Front := (Front mod Capacity) + 1;
         Used := Used - 1;

      end Get;

      function Count return Natural is
      begin
         return Used;
      end Count;

   end Buffer;

   -------------------------------------------------
   --              TEST OPERATIONS                --
   -------------------------------------------------

   Value : Integer;

begin

   Put_Line("------------------------------------");
   Put_Line("         BOUNDED BUFFER             ");
   Put_Line("------------------------------------");

   for Index in 1 .. 5 loop
      Buffer.Put(Index * 10);
   end loop;

   Put_Line(
      "Items stored:" &
      Natural'Image(Buffer.Count)
   );

   for Index in 1 .. 3 loop

      Buffer.Get(Value);

      Put_Line(
         "Removed:" &
         Integer'Image(Value)
      );

   end loop;

   Put_Line(
      "Remaining:" &
      Natural'Image(Buffer.Count)
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Bounded_Buffer_01;



----------------------------------------------------
--Output:


----------------------------------------------------
