with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Adjacency_Matrix_01 is

   -------------------------------------------------
   --              GRAPH DECLARATION              --
   -------------------------------------------------

   Vertices : constant := 5;

   type Matrix_Type is
      array (1 .. Vertices, 1 .. Vertices) of Natural;

   Graph : Matrix_Type := (others => (others => 0));

   -------------------------------------------------
   --              ADD EDGE                        --
   -------------------------------------------------

   procedure Add_Edge(A, B : Positive) is
   begin
      Graph(A, B) := 1;
      Graph(B, A) := 1;
   end Add_Edge;

begin

   -------------------------------------------------
   --              PROGRAM HEADER                 --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       ADJACENCY MATRIX             ");
   Put_Line("------------------------------------");

   Add_Edge(1, 2);
   Add_Edge(1, 3);
   Add_Edge(2, 4);
   Add_Edge(3, 4);
   Add_Edge(4, 5);

   -------------------------------------------------
   --              DISPLAY MATRIX                 --
   -------------------------------------------------

   for Row in Graph'Range(1) loop

      for Column in Graph'Range(2) loop

         Put(
            Natural'Image(Graph(Row, Column))
         );

      end loop;

      New_Line;

   end loop;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Adjacency_Matrix_01;



----------------------------------------------------
--Output:


----------------------------------------------------
