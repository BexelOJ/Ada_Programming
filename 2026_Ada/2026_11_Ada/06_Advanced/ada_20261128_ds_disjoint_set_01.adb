with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Disjoint_Set_01 is

   -------------------------------------------------
   --              DSU DECLARATION                --
   -------------------------------------------------

   Size : constant := 7;

   type Integer_Array is array (1 .. Size) of Integer;

   Parent : Integer_Array := (1, 2, 3, 4, 5, 6, 7);
   Rank   : Integer_Array := (others => 0);

   -------------------------------------------------
   --              FIND OPERATION                 --
   -------------------------------------------------

   function Find(X : Positive) return Positive is
   begin

      if Parent(X) /= X then
         Parent(X) := Find(Positive(Parent(X)));
      end if;

      return Positive(Parent(X));

   end Find;

   -------------------------------------------------
   --              UNION OPERATION                --
   -------------------------------------------------

   procedure Union(A, B : Positive) is

      Root_A : constant Positive := Find(A);
      Root_B : constant Positive := Find(B);

   begin

      if Root_A = Root_B then
         return;
      end if;

      if Rank(Root_A) < Rank(Root_B) then

         Parent(Root_A) := Root_B;

      elsif Rank(Root_A) > Rank(Root_B) then

         Parent(Root_B) := Root_A;

      else

         Parent(Root_B) := Root_A;
         Rank(Root_A) := Rank(Root_A) + 1;

      end if;

   end Union;

begin

   Put_Line("------------------------------------");
   Put_Line("          DISJOINT SET              ");
   Put_Line("------------------------------------");

   Union(1, 2);
   Union(2, 3);
   Union(4, 5);
   Union(6, 7);

   Union(3, 4);

   -------------------------------------------------
   --              CONNECTIVITY CHECK             --
   -------------------------------------------------

   for Index in 1 .. Size loop

      Put_Line(
         "Element" & Positive'Image(Index) &
         " Root:" &
         Positive'Image(Find(Index))
      );

   end loop;

   Put_Line("------------------------------------");

   if Find(1) = Find(5) then
      Put_Line("1 and 5 are connected.");
   else
      Put_Line("1 and 5 are not connected.");
   end if;

end Ada_20261128_DS_Disjoint_Set_01;



----------------------------------------------------
--Output:


----------------------------------------------------
