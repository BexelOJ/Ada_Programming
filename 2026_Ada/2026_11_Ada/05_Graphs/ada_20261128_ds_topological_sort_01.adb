with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Topological_Sort_01 is

   -------------------------------------------------
   --              GRAPH DECLARATION              --
   -------------------------------------------------

   Vertices : constant := 6;

   type Matrix_Type is
      array (1 .. Vertices, 1 .. Vertices) of Boolean;

   Graph : Matrix_Type := (others => (others => False));

   type Integer_Array is
      array (1 .. Vertices) of Integer;

   In_Degree : Integer_Array := (others => 0);

   type Queue_Array is
      array (1 .. Vertices) of Positive;

   Queue : Queue_Array;

   Front : Natural := 1;
   Rear  : Natural := 0;

   -------------------------------------------------
   --              ADD DIRECTED EDGE              --
   -------------------------------------------------

   procedure Add_Edge(A, B : Positive) is
   begin
      Graph(A, B) := True;
      In_Degree(B) := In_Degree(B) + 1;
   end Add_Edge;

   -------------------------------------------------
   --              TOPOLOGICAL SORT               --
   -------------------------------------------------

   Current : Positive;
   Processed : Natural := 0;

begin

   Put_Line("------------------------------------");
   Put_Line("       TOPOLOGICAL SORT             ");
   Put_Line("------------------------------------");

   Add_Edge(1, 2);
   Add_Edge(1, 3);
   Add_Edge(2, 4);
   Add_Edge(3, 4);
   Add_Edge(4, 5);
   Add_Edge(5, 6);

   -------------------------------------------------
   --              INITIALIZE QUEUE               --
   -------------------------------------------------

   for Vertex in 1 .. Vertices loop

      if In_Degree(Vertex) = 0 then

         Rear := Rear + 1;
         Queue(Rear) := Vertex;

      end if;

   end loop;

   -------------------------------------------------
   --              PROCESS VERTICES               --
   -------------------------------------------------

   Put("Order:");

   while Front <= Rear loop

      Current := Queue(Front);
      Front := Front + 1;

      Put(Positive'Image(Current));
      Processed := Processed + 1;

      for Neighbor in 1 .. Vertices loop

         if Graph(Current, Neighbor) then

            In_Degree(Neighbor) :=
               In_Degree(Neighbor) - 1;

            if In_Degree(Neighbor) = 0 then

               Rear := Rear + 1;
               Queue(Rear) := Neighbor;

            end if;

         end if;

      end loop;

   end loop;

   New_Line;

   if Processed /= Vertices then
      Put_Line("Cycle detected: not a DAG!");
   end if;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Topological_Sort_01;



----------------------------------------------------


-- All 11 graph programs are covered.
-- Program	Main concept
-- Adjacency List	Neighbour lists
-- Adjacency Matrix	2D graph representation
-- Bellman-Ford	Shortest paths, negative weights
-- BFS	Queue-based traversal
-- DFS	Recursive traversal
-- Dijkstra	Shortest paths, non-negative weights
-- Floyd-Warshall	All-pairs shortest paths
-- Graph	Basic graph representation
-- Kruskal	Minimum Spanning Tree
-- Prim	Minimum Spanning Tree
-- Topological Sort	DAG ordering


-- Important learning notes:
-- - BFS and DFS examples use undirected graphs.
-- - Bellman-Ford and Dijkstra demonstrate shortest-path algorithms.
-- - Kruskal and Prim demonstrate two different MST approaches.
-- - Topological sorting applies to directed acyclic graphs.
--   - These are fixed-size learning implementations; later we can develop dynamic versions with proper memory management.



----------------------------------------------------
--Output:


----------------------------------------------------
