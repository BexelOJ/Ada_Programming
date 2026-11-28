with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Red_Black_Tree_01 is

   type Color_Type is (Red, Black);

   type Node;
   type Node_Access is access Node;

   type Node is record
      Value : Integer;
      Color : Color_Type := Red;
      Left  : Node_Access := null;
      Right : Node_Access := null;
   end record;

   Root : Node_Access := null;

   procedure Inorder
     (Current : Node_Access) is
   begin
      if Current /= null then

         Inorder(Current.Left);

         Put(Integer'Image(Current.Value));

         Put(" - ");
         Put_Line(Color_Type'Image(Current.Color));

         Inorder(Current.Right);

      end if;
   end Inorder;

begin

   --------------------------------------------------
   --             CREATE RED-BLACK TREE            --
   --------------------------------------------------

   Root := new Node'(20, Black, null, null);

   Root.Left :=
      new Node'(10, Red, null, null);

   Root.Right :=
      new Node'(30, Red, null, null);

   Root.Left.Left :=
      new Node'(5, Black, null, null);

   Root.Left.Right :=
      new Node'(15, Black, null, null);

   Root.Right.Left :=
      new Node'(25, Black, null, null);

   Root.Right.Right :=
      new Node'(35, Black, null, null);

   --------------------------------------------------
   --                   DISPLAY                    --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("          RED-BLACK TREE            ");
   Put_Line("------------------------------------");

   Inorder(Root);

   Put_Line("------------------------------------");

end Ada_20261128_DS_Red_Black_Tree_01;



----------------------------------------------------
--Output:


----------------------------------------------------
