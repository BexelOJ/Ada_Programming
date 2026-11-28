with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Segment_Tree_01 is

   -------------------------------------------------
   --              TREE DECLARATION               --
   -------------------------------------------------

   Size : constant := 8;

   type Integer_Array is array (1 .. 4 * Size) of Integer;

   Tree : Integer_Array := (others => 0);

   Values : constant array (1 .. Size) of Integer :=
      (2, 4, 6, 8, 10, 12, 14, 16);

   -------------------------------------------------
   --              BUILD TREE                     --
   -------------------------------------------------

   procedure Build(Node, Left, Right : Positive) is

      Middle : Positive;

   begin

      if Left = Right then

         Tree(Node) := Values(Left);

      else

         Middle := (Left + Right) / 2;

         Build(Node * 2, Left, Middle);
         Build(Node * 2 + 1, Middle + 1, Right);

         Tree(Node) :=
            Tree(Node * 2) + Tree(Node * 2 + 1);

      end if;

   end Build;

   -------------------------------------------------
   --              RANGE QUERY                    --
   -------------------------------------------------

   function Query(
      Node, Left, Right, QL, QR : Positive
   ) return Integer is

      Middle : Positive;

   begin

      if QL <= Left and Right <= QR then
         return Tree(Node);
      end if;

      if Right < QL or Left > QR then
         return 0;
      end if;

      Middle := (Left + Right) / 2;

      return
         Query(Node * 2, Left, Middle, QL, QR) +
         Query(Node * 2 + 1, Middle + 1, Right, QL, QR);

   end Query;

begin

   Put_Line("------------------------------------");
   Put_Line("          SEGMENT TREE              ");
   Put_Line("------------------------------------");

   Build(1, 1, Size);

   Put_Line(
      "Sum [1..4]:" &
      Integer'Image(Query(1, 1, Size, 1, 4))
   );

   Put_Line(
      "Sum [3..6]:" &
      Integer'Image(Query(1, 1, Size, 3, 6))
   );

   Put_Line(
      "Sum [1..8]:" &
      Integer'Image(Query(1, 1, Size, 1, 8))
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Segment_Tree_01;



----------------------------------------------------
--Output:


----------------------------------------------------
