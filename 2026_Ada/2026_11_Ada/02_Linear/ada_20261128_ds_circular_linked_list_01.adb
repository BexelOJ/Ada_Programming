with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Circular_Linked_List_01 is

   -------------------------------------------------
   --              NODE DECLARATION               --
   -------------------------------------------------

   type Node;
   type Node_Access is access Node;

   type Node is record
      Data : Integer;
      Next : Node_Access;
   end record;

   Head : Node_Access := null;
   Tail : Node_Access := null;

   -------------------------------------------------
   --              INSERT AT END                  --
   -------------------------------------------------

   procedure Insert (Value : Integer) is
      New_Node : constant Node_Access :=
         new Node'(Value, null);
   begin
      if Head = null then
         Head := New_Node;
         Tail := New_Node;
         New_Node.Next := New_Node;
      else
         New_Node.Next := Head;
         Tail.Next := New_Node;
         Tail := New_Node;
      end if;
   end Insert;

   -------------------------------------------------
   --              DISPLAY CIRCULAR LIST          --
   -------------------------------------------------

   procedure Display is
      Current : Node_Access := Head;
   begin
      if Head = null then
         Put_Line("List is empty.");
         return;
      end if;

      loop
         Put(Integer'Image(Current.Data));
         Put(" -> ");

         Current := Current.Next;

         exit when Current = Head;
      end loop;

      Put_Line("(HEAD)");
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       CIRCULAR LINKED LIST        ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --               INSERT ELEMENTS               --
   -------------------------------------------------

   Insert(10);
   Insert(20);
   Insert(30);
   Insert(40);

   -------------------------------------------------
   --                DISPLAY LIST                  --
   -------------------------------------------------

   Display;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Circular_Linked_List_01;



----------------------------------------------------
--Output:


----------------------------------------------------
