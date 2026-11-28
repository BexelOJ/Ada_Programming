with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Sparse_Table_01 is

   -------------------------------------------------
   --              TABLE DECLARATION              --
   -------------------------------------------------

   Size  : constant := 8;
   Levels : constant := 4;

   type Matrix_Type is
      array (1 .. Levels, 1 .. Size) of Integer;

   Table : Matrix_Type := (others => (others => 0));

   Values : constant array (1 .. Size) of Integer :=
      (7, 2, 9, 4, 1, 6, 3, 8);

   -------------------------------------------------
   --              BUILD TABLE                    --
   -------------------------------------------------

   procedure Build is
   begin

      for Index in 1 .. Size loop
         Table(1, Index) := Values(Index);
      end loop;

      for Level in 2 .. Levels loop

         for Index in 1 .. Size loop

            declare
               Half : constant Positive :=
                  2 ** (Level - 2);
            begin

               if Index + 2 * Half - 1 <= Size then

                  Table(Level, Index) :=
                     Integer'Min(
                        Table(Level - 1, Index),
                        Table(Level - 1, Index + Half)
                     );

               end if;

            end;

         end loop;

      end loop;

   end Build;

   -------------------------------------------------
   --              RANGE MINIMUM                  --
   -------------------------------------------------

   function Range_Minimum(L, R : Positive) return Integer is

      Length : constant Positive := R - L + 1;

      Level : Natural := 0;
      Block : Natural := 1;

   begin

      while Block * 2 <= Length loop
         Block := Block * 2;
         Level := Level + 1;
      end loop;

      return Integer'Min(
         Table(Level + 1, L),
         Table(Level + 1, R - Block + 1)
      );

   end Range_Minimum;

begin

   Put_Line("------------------------------------");
   Put_Line("          SPARSE TABLE              ");
   Put_Line("------------------------------------");

   Build;

   Put_Line(
      "Minimum [1..4]:" &
      Integer'Image(Range_Minimum(1, 4))
   );

   Put_Line(
      "Minimum [3..7]:" &
      Integer'Image(Range_Minimum(3, 7))
   );

   Put_Line(
      "Minimum [2..8]:" &
      Integer'Image(Range_Minimum(2, 8))
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Sparse_Table_01;



----------------------------------------------------
--Output:


----------------------------------------------------
