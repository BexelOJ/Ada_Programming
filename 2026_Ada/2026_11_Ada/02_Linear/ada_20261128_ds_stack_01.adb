with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Stack_01 is

   -------------------------------------------------
   --              STACK DECLARATION              --
   -------------------------------------------------

   Capacity : constant Positive := 5;

   type Stack_Array is
      array (1 .. Capacity) of Integer;

   Stack : Stack_Array;
   Top   : Natural := 0;

   -------------------------------------------------
   --                PUSH OPERATION               --
   -------------------------------------------------

   procedure Push (Value : Integer) is
   begin
      if Top = Capacity then
         Put_Line("Stack Overflow.");
      else
         Top := Top + 1;
         Stack(Top) := Value;
      end if;
   end Push;

   -------------------------------------------------
   --                 POP OPERATION               --
   -------------------------------------------------

   procedure Pop is
   begin
      if Top = 0 then
         Put_Line("Stack Underflow.");
      else
         Put_Line(
            "Popped:" & Integer'Image(Stack(Top))
         );

         Top := Top - 1;
      end if;
   end Pop;

   -------------------------------------------------
   --                 PEEK OPERATION              --
   -------------------------------------------------

   procedure Peek is
   begin
      if Top = 0 then
         Put_Line("Stack is empty.");
      else
         Put_Line(
            "Top:" & Integer'Image(Stack(Top))
         );
      end if;
   end Peek;

   -------------------------------------------------
   --                DISPLAY STACK                --
   -------------------------------------------------

   procedure Display is
   begin
      if Top = 0 then
         Put_Line("Stack is empty.");
         return;
      end if;

      for Index in reverse 1 .. Top loop
         Put_Line(Integer'Image(Stack(Index)));
      end loop;
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       STACK - ARRAY BASED         ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --                PUSH ELEMENTS                --
   -------------------------------------------------

   Push(10);
   Push(20);
   Push(30);
   Push(40);

   -------------------------------------------------
   --                DISPLAY STACK                --
   -------------------------------------------------

   Put_Line("Stack Elements:");
   Display;

   -------------------------------------------------
   --                PEEK ELEMENT                 --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Peek;

   -------------------------------------------------
   --                POP ELEMENT                 --
   -------------------------------------------------

   Pop;

   Put_Line("After POP:");
   Display;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Stack_01;



----------------------------------------------------
--Output:


----------------------------------------------------
