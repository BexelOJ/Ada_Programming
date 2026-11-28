with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_DFS_01 is

   -------------------------------------------------
   --              GRAPH DECLARATION              --
   -------------------------------------------------

   Vertices : constant := 5;

   type Matrix_Type is
      array (1 .. Vertices, 1 .. Vertices) of Boolean;

   Graph : Matrix_Type := (others => (others => False));

   type Boolean_Array is
      array (1 .. Vertices) of Boolean;

   Visited : Boolean_Array := (others => False);

   -------------------------------------------------
   --              ADD EDGE                        --
   -------------------------------------------------

   procedure Add_Edge(A, B : Positive) is
   begin
      Graph(A, B) := True;
      Graph(B, A) := True;
   end Add_Edge;

   -------------------------------------------------
   --              DFS ALGORITHM                   --
   -------------------------------------------------

   procedure DFS(Vertex : Positive) is
   begin

      Visited(Vertex) := True;

      Put(Positive'Image(Vertex));

      for Neighbor in 1 .. Vertices loop

         if Graph(Vertex, Neighbor)
           and not Visited(Neighbor)
         then

            DFS(Neighbor);

         end if;

      end loop;

   end DFS;

begin

   Put_Line("------------------------------------");
   Put_Line("       DEPTH FIRST SEARCH           ");
   Put_Line("------------------------------------");

   Add_Edge(1, 2);
   Add_Edge(1, 3);
   Add_Edge(2, 4);
   Add_Edge(2, 5);

   Put("Traversal:");

   DFS(1);

   New_Line;
   Put_Line("------------------------------------");

end Ada_20261128_DS_DFS_01;



----------------------------------------------------
--Output:


----------------------------------------------------
