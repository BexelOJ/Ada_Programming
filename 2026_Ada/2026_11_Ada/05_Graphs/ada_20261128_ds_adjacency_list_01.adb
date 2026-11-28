with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Adjacency_List_01 is

   -------------------------------------------------
   --              GRAPH DECLARATION              --
   -------------------------------------------------

   Max_Vertices : constant := 5;
   Max_Degree   : constant := 4;

   type Neighbor_Array is
      array (1 .. Max_Degree) of Natural;

   type Vertex_Record is record
      Neighbors : Neighbor_Array := (others => 0);
      Count     : Natural := 0;
   end record;

   type Graph_Array is
      array (1 .. Max_Vertices) of Vertex_Record;

   Graph : Graph_Array;

   -------------------------------------------------
   --              ADD EDGE                        --
   -------------------------------------------------

   procedure Add_Edge(A, B : Positive) is
   begin
      Graph(A).Count := Graph(A).Count + 1;
      Graph(A).Neighbors(Graph(A).Count) := B;

      Graph(B).Count := Graph(B).Count + 1;
      Graph(B).Neighbors(Graph(B).Count) := A;
   end Add_Edge;

   -------------------------------------------------
   --              DISPLAY GRAPH                   --
   -------------------------------------------------

   procedure Display is
   begin
      for Vertex in Graph'Range loop

         Put("Vertex" & Positive'Image(Vertex));
         Put(" -> ");

         for Index in 1 .. Graph(Vertex).Count loop
            Put(
               Positive'Image(
                  Graph(Vertex).Neighbors(Index)
               )
            );
         end loop;

         New_Line;

      end loop;
   end Display;

begin

   -------------------------------------------------
   --              PROGRAM HEADER                 --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("       ADA DATA STRUCTURES          ");
   Put_Line("       ADJACENCY LIST               ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              ADD GRAPH EDGES                 --
   -------------------------------------------------

   Add_Edge(1, 2);
   Add_Edge(1, 3);
   Add_Edge(2, 4);
   Add_Edge(3, 4);
   Add_Edge(4, 5);

   -------------------------------------------------
   --              DISPLAY GRAPH                  --
   -------------------------------------------------

   Display;

   -------------------------------------------------
   --              PROGRAM FOOTER                 --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Adjacency_List_01;



----------------------------------------------------
--Output:


----------------------------------------------------
