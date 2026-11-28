with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Singly_Linked_List_02 is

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

   -------------------------------------------------
   --             INSERT AT BEGINNING             --
   -------------------------------------------------

   procedure Insert (Value : Integer) is
   begin
      Head := new Node'(Data => Value, Next => Head);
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

   -------------------------------------------------
   --                 SEARCH NODE                 --
   -------------------------------------------------

   procedure Search (Value : Integer) is
      Current : Node_Access := Head;
   begin
      while Current /= null loop
         if Current.Data = Value then
            Put_Line("Value found.");
            return;
         end if;

         Current := Current.Next;
      end loop;

      Put_Line("Value not found.");
   end Search;

   -------------------------------------------------
   --                DELETE NODE                  --
   -------------------------------------------------

   procedure Delete (Value : Integer) is
      Current  : Node_Access := Head;
      Previous : Node_Access := null;
   begin
      while Current /= null loop

         if Current.Data = Value then

            if Previous = null then
               Head := Current.Next;
            else
               Previous.Next := Current.Next;
            end if;

            return;
         end if;

         Previous := Current;
         Current := Current.Next;

      end loop;
   end Delete;

   -------------------------------------------------
   --                COUNT NODES                  --
   -------------------------------------------------

   function Count return Natural is
      Current : Node_Access := Head;
      Total   : Natural := 0;
   begin
      while Current /= null loop
         Total := Total + 1;
         Current := Current.Next;
      end loop;

      return Total;
   end Count;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       SINGLY LINKED LIST          ");
   Put_Line("             PROGRAM 02            ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --               INSERT ELEMENTS               --
   -------------------------------------------------

   Insert(30);
   Insert(20);
   Insert(10);

   Put_Line("Original List:");
   Display;

   -------------------------------------------------
   --                 SEARCH NODE                 --
   -------------------------------------------------

   Search(20);

   -------------------------------------------------
   --                 DELETE NODE                 --
   -------------------------------------------------

   Delete(20);

   Put_Line("After Deletion:");
   Display;

   -------------------------------------------------
   --                COUNT NODES                  --
   -------------------------------------------------

   Put_Line(
      "Node Count:" & Natural'Image(Count)
   );

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Singly_Linked_List_02;



----------------------------------------------------
--Output:


----------------------------------------------------
