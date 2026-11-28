with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_AVL_Tree_01 is

   type Node;
   type Node_Access is access Node;

   type Node is record
      Value  : Integer;
      Height : Integer := 1;
      Left   : Node_Access := null;
      Right  : Node_Access := null;
   end record;

   Root : Node_Access := null;

   function Height
     (Current : Node_Access) return Integer is
   begin
      if Current = null then
         return 0;
      end if;

      return Current.Height;
   end Height;

   function Maximum
     (A, B : Integer) return Integer is
   begin
      if A > B then
         return A;
      end if;

      return B;
   end Maximum;

   function Balance
     (Current : Node_Access) return Integer is
   begin
      if Current = null then
         return 0;
      end if;

      return Height(Current.Left) -
             Height(Current.Right);
   end Balance;

   procedure Update_Height
     (Current : Node_Access) is
   begin
      Current.Height :=
         1 + Maximum(
            Height(Current.Left),
            Height(Current.Right)
         );
   end Update_Height;

   function Rotate_Right
     (Y : Node_Access) return Node_Access is

      X    : Node_Access := Y.Left;
      Temp : Node_Access := X.Right;

   begin
      X.Right := Y;
      Y.Left := Temp;

      Update_Height(Y);
      Update_Height(X);

      return X;
   end Rotate_Right;

   function Rotate_Left
     (X : Node_Access) return Node_Access is

      Y    : Node_Access := X.Right;
      Temp : Node_Access := Y.Left;

   begin
      Y.Left := X;
      X.Right := Temp;

      Update_Height(X);
      Update_Height(Y);

      return Y;
   end Rotate_Left;

   function Insert
     (Current : Node_Access;
      Value   : Integer) return Node_Access is

      New_Root : Node_Access := Current;
      BF       : Integer;

   begin
      if Current = null then
         return new Node'
           (Value, 1, null, null);
      end if;

      if Value < Current.Value then

         Current.Left :=
            Insert(Current.Left, Value);

      elsif Value > Current.Value then

         Current.Right :=
            Insert(Current.Right, Value);

      else
         return Current;
      end if;

      Update_Height(Current);

      BF := Balance(Current);

      -- Left Left Case
      if BF > 1 and then
         Value < Current.Left.Value
      then
         return Rotate_Right(Current);
      end if;

      -- Right Right Case
      if BF < -1 and then
         Value > Current.Right.Value
      then
         return Rotate_Left(Current);
      end if;

      -- Left Right Case
      if BF > 1 and then
         Value > Current.Left.Value
      then
         Current.Left :=
            Rotate_Left(Current.Left);

         return Rotate_Right(Current);
      end if;

      -- Right Left Case
      if BF < -1 and then
         Value < Current.Right.Value
      then
         Current.Right :=
            Rotate_Right(Current.Right);

         return Rotate_Left(Current);
      end if;

      New_Root := Current;

      return New_Root;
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

   Root := Insert(Root, 30);
   Root := Insert(Root, 20);
   Root := Insert(Root, 10);
   Root := Insert(Root, 25);
   Root := Insert(Root, 40);
   Root := Insert(Root, 50);

   --------------------------------------------------
   --                   DISPLAY                    --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("             AVL TREE              ");
   Put_Line("------------------------------------");

   Put("Inorder:");

   Inorder(Root);

   New_Line;

   Put_Line(
      "Root Value:" &
      Integer'Image(Root.Value)
   );

   Put_Line(
      "Root Height:" &
      Integer'Image(Root.Height)
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_AVL_Tree_01;



----------------------------------------------------
--Output:


----------------------------------------------------
