with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Graph_01 is

   -------------------------------------------------
   --              GRAPH DECLARATION              --
   -------------------------------------------------

   Vertices : constant := 5;

   type Matrix_Type is
      array (1 .. Vertices, 1 .. Vertices) of Boolean;

   Graph : Matrix_Type := (others => (others => False));

   -------------------------------------------------
   --              GRAPH OPERATIONS               --
   -------------------------------------------------

   procedure Add_Edge(A, B : Positive) is
   begin
      Graph(A, B) := True;
      Graph(B, A) := True;
   end Add_Edge;

   procedure Display is
   begin

      for Row in Graph'Range(1) loop

         for Column in Graph'Range(2) loop

            if Graph(Row, Column) then
               Put(" 1");
            else
               Put(" 0");
            end if;

         end loop;

         New_Line;

      end loop;

   end Display;

begin

   Put_Line("------------------------------------");
   Put_Line("          BASIC GRAPH               ");
   Put_Line("------------------------------------");

   Add_Edge(1, 2);
   Add_Edge(1, 3);
   Add_Edge(2, 4);
   Add_Edge(3, 5);

   Display;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Graph_01;



----------------------------------------------------
--Output:


----------------------------------------------------
