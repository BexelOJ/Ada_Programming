with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Singly_Linked_List_01 is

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
         new Node'(Data => Value, Next => null);
   begin
      if Head = null then
         Head := New_Node;
         Tail := New_Node;
      else
         Tail.Next := New_Node;
         Tail := New_Node;
      end if;
   end Insert;

   -------------------------------------------------
   --                DISPLAY LIST                  --
   -------------------------------------------------

   procedure Display is
      Current : Node_Access := Head;
   begin
      while Current /= null loop
         Put(Integer'Image(Current.Data));
         Put(" -> ");
         Current := Current.Next;
      end loop;

      Put_Line("NULL");
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       SINGLY LINKED LIST          ");
   Put_Line("             PROGRAM 01            ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --               INSERT ELEMENTS               --
   -------------------------------------------------

   Insert(10);
   Insert(20);
   Insert(30);
   Insert(40);
   Insert(50);

   -------------------------------------------------
   --                DISPLAY LIST                  --
   -------------------------------------------------

   Put_Line("Linked List:");

   Display;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Singly_Linked_List_01;



----------------------------------------------------
--Output:


----------------------------------------------------
