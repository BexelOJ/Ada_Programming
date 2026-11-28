with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_BFS_01 is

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

   type Queue_Array is
      array (1 .. Vertices) of Positive;

   Queue : Queue_Array;

   Front : Natural := 1;
   Rear  : Natural := 0;

   -------------------------------------------------
   --              ADD EDGE                        --
   -------------------------------------------------

   procedure Add_Edge(A, B : Positive) is
   begin
      Graph(A, B) := True;
      Graph(B, A) := True;
   end Add_Edge;

   -------------------------------------------------
   --              BFS ALGORITHM                   --
   -------------------------------------------------

   procedure BFS(Start : Positive) is
      Current : Positive;
   begin

      Rear := Rear + 1;
      Queue(Rear) := Start;
      Visited(Start) := True;

      while Front <= Rear loop

         Current := Queue(Front);
         Front := Front + 1;

         Put(Positive'Image(Current));

         for Neighbor in 1 .. Vertices loop

            if Graph(Current, Neighbor)
              and not Visited(Neighbor)
            then

               Rear := Rear + 1;
               Queue(Rear) := Neighbor;
               Visited(Neighbor) := True;

            end if;

         end loop;

      end loop;

   end BFS;

begin

   Put_Line("------------------------------------");
   Put_Line("       BREADTH FIRST SEARCH         ");
   Put_Line("------------------------------------");

   Add_Edge(1, 2);
   Add_Edge(1, 3);
   Add_Edge(2, 4);
   Add_Edge(2, 5);

   Put("Traversal:");

   BFS(1);

   New_Line;
   Put_Line("------------------------------------");

end Ada_20261128_DS_BFS_01;



----------------------------------------------------
--Output:


----------------------------------------------------
