with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Binary_Search_Tree_01 is

   type Node;
   type Node_Access is access Node;

   type Node is record
      Value : Integer;
      Left  : Node_Access := null;
      Right : Node_Access := null;
   end record;

   Root : Node_Access := null;

   procedure Insert
     (Current : in out Node_Access;
      Value   : Integer) is
   begin
      if Current = null then

         Current := new Node'
           (Value, null, null);

      elsif Value < Current.Value then

         Insert(Current.Left, Value);

      elsif Value > Current.Value then

         Insert(Current.Right, Value);

      end if;
   end Insert;

   procedure Inorder
     (Current : Node_Access) is
   begin
      if Current /= null then

         Inorder(Current.Left);

         Put(Integer'Image(Current.Value));

         Inorder(Current.Right);

      end if;
   end Inorder;

begin

   --------------------------------------------------
   --                   INSERT                     --
   --------------------------------------------------

   Insert(Root, 50);
   Insert(Root, 30);
   Insert(Root, 70);
   Insert(Root, 20);
   Insert(Root, 40);
   Insert(Root, 60);
   Insert(Root, 80);

   --------------------------------------------------
   --                   DISPLAY                    --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       BINARY SEARCH TREE           ");
   Put_Line("------------------------------------");

   Put("Inorder:");

   Inorder(Root);

   New_Line;
   Put_Line("------------------------------------");

end Ada_20261128_DS_Binary_Search_Tree_01;



----------------------------------------------------
--Output:


----------------------------------------------------
