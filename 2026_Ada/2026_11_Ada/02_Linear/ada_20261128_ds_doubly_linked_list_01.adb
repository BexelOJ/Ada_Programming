with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Doubly_Linked_List_01 is

   -------------------------------------------------
   --              NODE DECLARATION               --
   -------------------------------------------------

   type Node;
   type Node_Access is access Node;

   type Node is record
      Data : Integer;
      Prev : Node_Access;
      Next : Node_Access;
   end record;

   Head : Node_Access := null;
   Tail : Node_Access := null;

   -------------------------------------------------
   --              INSERT AT END                  --
   -------------------------------------------------

   procedure Insert (Value : Integer) is
      New_Node : constant Node_Access :=
         new Node'(Value, Tail, null);
   begin
      if Head = null then
         Head := New_Node;
      else
         Tail.Next := New_Node;
      end if;

      Tail := New_Node;
   end Insert;

   -------------------------------------------------
   --              FORWARD TRAVERSAL              --
   -------------------------------------------------

   procedure Display_Forward is
      Current : Node_Access := Head;
   begin
      while Current /= null loop
         Put(Integer'Image(Current.Data));
         Put(" <-> ");
         Current := Current.Next;
      end loop;

      Put_Line("NULL");
   end Display_Forward;

   -------------------------------------------------
   --             BACKWARD TRAVERSAL              --
   -------------------------------------------------

   procedure Display_Backward is
      Current : Node_Access := Tail;
   begin
      while Current /= null loop
         Put(Integer'Image(Current.Data));
         Put(" <-> ");
         Current := Current.Prev;
      end loop;

      Put_Line("NULL");
   end Display_Backward;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("        DOUBLY LINKED LIST         ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --               INSERT ELEMENTS               --
   -------------------------------------------------

   Insert(10);
   Insert(20);
   Insert(30);
   Insert(40);

   -------------------------------------------------
   --              FORWARD DISPLAY                --
   -------------------------------------------------

   Put_Line("Forward Traversal:");
   Display_Forward;

   -------------------------------------------------
   --             BACKWARD DISPLAY                --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("Backward Traversal:");
   Display_Backward;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Doubly_Linked_List_01;



----------------------------------------------------
--Output:


----------------------------------------------------
