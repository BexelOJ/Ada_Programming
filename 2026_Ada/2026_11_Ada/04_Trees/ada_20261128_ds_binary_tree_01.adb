with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Binary_Tree_01 is

   type Node;
   type Node_Access is access Node;

   type Node is record
      Value : Integer;
      Left  : Node_Access := null;
      Right : Node_Access := null;
   end record;

   Root : Node_Access := null;

   procedure Display_Preorder
     (Current : Node_Access) is
   begin
      if Current /= null then
         Put(Integer'Image(Current.Value));

         Display_Preorder(Current.Left);
         Display_Preorder(Current.Right);
      end if;
   end Display_Preorder;

begin

   --------------------------------------------------
   --              CREATE BINARY TREE              --
   --------------------------------------------------

   Root := new Node'(10, null, null);

   Root.Left :=
      new Node'(20, null, null);

   Root.Right :=
      new Node'(30, null, null);

   Root.Left.Left :=
      new Node'(40, null, null);

   Root.Left.Right :=
      new Node'(50, null, null);

   Root.Right.Left :=
      new Node'(60, null, null);

   --------------------------------------------------
   --                  DISPLAY                     --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("          BINARY TREE               ");
   Put_Line("------------------------------------");

   Put("Preorder:");

   Display_Preorder(Root);

   New_Line;
   Put_Line("------------------------------------");

end Ada_20261128_DS_Binary_Tree_01;



----------------------------------------------------
--Output:


----------------------------------------------------
