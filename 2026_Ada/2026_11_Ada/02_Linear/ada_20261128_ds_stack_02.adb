with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Stack_02 is

   -------------------------------------------------
   --              NODE DECLARATION               --
   -------------------------------------------------

   type Node;
   type Node_Access is access Node;

   type Node is record
      Data : Integer;
      Next : Node_Access;
   end record;

   Top : Node_Access := null;

   -------------------------------------------------
   --                PUSH OPERATION               --
   -------------------------------------------------

   procedure Push (Value : Integer) is
   begin
      Top := new Node'(Value, Top);
   end Push;

   -------------------------------------------------
   --                 POP OPERATION               --
   -------------------------------------------------

   procedure Pop is
      Temp : Node_Access := Top;
   begin
      if Top = null then
         Put_Line("Stack Underflow.");
      else
         Put_Line(
            "Popped:" & Integer'Image(Top.Data)
         );

         Top := Top.Next;
      end if;
   end Pop;

   -------------------------------------------------
   --                 PEEK OPERATION              --
   -------------------------------------------------

   procedure Peek is
   begin
      if Top = null then
         Put_Line("Stack is empty.");
      else
         Put_Line(
            "Top:" & Integer'Image(Top.Data)
         );
      end if;
   end Peek;

   -------------------------------------------------
   --                DISPLAY STACK                --
   -------------------------------------------------

   procedure Display is
      Current : Node_Access := Top;
   begin
      while Current /= null loop
         Put_Line(Integer'Image(Current.Data));
         Current := Current.Next;
      end loop;
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("      STACK - LINKED LIST          ");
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

end Ada_20261128_DS_Stack_02;



----------------------------------------------------
--Output:


----------------------------------------------------
