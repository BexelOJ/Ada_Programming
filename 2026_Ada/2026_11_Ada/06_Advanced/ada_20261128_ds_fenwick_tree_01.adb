with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Fenwick_Tree_01 is

   -------------------------------------------------
   --              TREE DECLARATION               --
   -------------------------------------------------

   Size : constant := 8;

   type Integer_Array is array (0 .. Size) of Integer;

   Tree : Integer_Array := (others => 0);

   Values : constant Integer_Array :=
      (0, 2, 4, 6, 8, 10, 12, 14, 16);

   -------------------------------------------------
   --              UPDATE OPERATION               --
   -------------------------------------------------

   procedure Update(Index : Positive; Value : Integer) is
      Position : Natural := Index;
   begin

      while Position <= Size loop

         Tree(Position) := Tree(Position) + Value;

         Position :=
            Position + (Position and (-Position));

      end loop;

   end Update;

   -------------------------------------------------
   --              PREFIX SUM                     --
   -------------------------------------------------

   function Prefix_Sum(Index : Natural) return Integer is

      Position : Natural := Index;
      Result   : Integer := 0;

   begin

      while Position > 0 loop

         Result := Result + Tree(Position);

         Position :=
            Position - (Position and (-Position));

      end loop;

      return Result;

   end Prefix_Sum;

begin

   Put_Line("------------------------------------");
   Put_Line("          FENWICK TREE              ");
   Put_Line("------------------------------------");

   for Index in 1 .. Size loop
      Update(Index, Values(Index));
   end loop;

   Put_Line(
      "Prefix Sum 4:" &
      Integer'Image(Prefix_Sum(4))
   );

   Put_Line(
      "Prefix Sum 8:" &
      Integer'Image(Prefix_Sum(8))
   );

   Update(3, 5);

   Put_Line("After adding 5 at index 3:");

   Put_Line(
      "Prefix Sum 4:" &
      Integer'Image(Prefix_Sum(4))
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Fenwick_Tree_01;



----------------------------------------------------
--Output:


----------------------------------------------------
