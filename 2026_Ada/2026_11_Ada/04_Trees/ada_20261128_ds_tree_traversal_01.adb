with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Tree_Traversal_01 is

   type Node;
   type Node_Access is access Node;

   type Node is record
      Value : Integer;
      Left  : Node_Access := null;
      Right : Node_Access := null;
   end record;

   Root : Node_Access := null;

   procedure Preorder
     (Current : Node_Access) is
   begin
      if Current /= null then
         Put(Integer'Image(Current.Value));

         Preorder(Current.Left);
         Preorder(Current.Right);
      end if;
   end Preorder;

   procedure Inorder
     (Current : Node_Access) is
   begin
      if Current /= null then
         Inorder(Current.Left);

         Put(Integer'Image(Current.Value));

         Inorder(Current.Right);
      end if;
   end Inorder;

   procedure Postorder
     (Current : Node_Access) is
   begin
      if Current /= null then
         Postorder(Current.Left);
         Postorder(Current.Right);

         Put(Integer'Image(Current.Value));
      end if;
   end Postorder;

begin

   --------------------------------------------------
   --              CREATE BINARY TREE              --
   --------------------------------------------------

   Root := new Node'(1, null, null);

   Root.Left :=
      new Node'(2, null, null);

   Root.Right :=
      new Node'(3, null, null);

   Root.Left.Left :=
      new Node'(4, null, null);

   Root.Left.Right :=
      new Node'(5, null, null);

   Root.Right.Left :=
      new Node'(6, null, null);

   Root.Right.Right :=
      new Node'(7, null, null);

   --------------------------------------------------
   --                   TRAVERSAL                  --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("          TREE TRAVERSAL            ");
   Put_Line("------------------------------------");

   Put("Preorder : ");
   Preorder(Root);

   New_Line;

   Put("Inorder  : ");
   Inorder(Root);

   New_Line;

   Put("Postorder: ");
   Postorder(Root);

   New_Line;
   Put_Line("------------------------------------");

end Ada_20261128_DS_Tree_Traversal_01;



----------------------------------------------------
--Output:


----------------------------------------------------
