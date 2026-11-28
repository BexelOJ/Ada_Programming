with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Dijkstra_01 is

   -------------------------------------------------
   --              GRAPH DECLARATION              --
   -------------------------------------------------

   Vertices : constant := 5;
   Infinity : constant := 100_000;

   type Matrix_Type is
      array (1 .. Vertices, 1 .. Vertices) of Natural;

   Graph : Matrix_Type := (others => (others => 0));

   type Integer_Array is
      array (1 .. Vertices) of Integer;

   type Boolean_Array is
      array (1 .. Vertices) of Boolean;

   Distance : Integer_Array := (others => Infinity);
   Visited  : Boolean_Array := (others => False);

   -------------------------------------------------
   --              ADD EDGE                        --
   -------------------------------------------------

   procedure Add_Edge(A, B : Positive; W : Natural) is
   begin
      Graph(A, B) := W;
      Graph(B, A) := W;
   end Add_Edge;

   -------------------------------------------------
   --              DIJKSTRA                        --
   -------------------------------------------------

   procedure Dijkstra(Start : Positive) is

      Current : Positive;
      Minimum : Integer;

   begin

      Distance(Start) := 0;

      for Pass in 1 .. Vertices loop

         Current := Start;
         Minimum := Infinity;

         for Vertex in 1 .. Vertices loop

            if not Visited(Vertex)
              and Distance(Vertex) < Minimum
            then

               Minimum := Distance(Vertex);
               Current := Vertex;

            end if;

         end loop;

         if Minimum = Infinity then
            exit;
         end if;

         Visited(Current) := True;

         for Neighbor in 1 .. Vertices loop

            if Graph(Current, Neighbor) > 0
              and not Visited(Neighbor)
            then

               if Distance(Current) +
                 Integer(Graph(Current, Neighbor))
                 < Distance(Neighbor)
               then

                  Distance(Neighbor) :=
                     Distance(Current) +
                     Integer(Graph(Current, Neighbor));

               end if;

            end if;

         end loop;

      end loop;

   end Dijkstra;

begin

   Put_Line("------------------------------------");
   Put_Line("       DIJKSTRA ALGORITHM           ");
   Put_Line("------------------------------------");

   Add_Edge(1, 2, 10);
   Add_Edge(1, 3, 5);
   Add_Edge(2, 3, 2);
   Add_Edge(2, 4, 1);
   Add_Edge(3, 4, 9);
   Add_Edge(3, 5, 2);
   Add_Edge(5, 4, 6);

   Dijkstra(1);

   for Vertex in Distance'Range loop

      Put("Vertex" & Positive'Image(Vertex));
      Put(" Distance:");

      if Distance(Vertex) = Infinity then
         Put_Line(" Unreachable");
      else
         Put_Line(Integer'Image(Distance(Vertex)));
      end if;

   end loop;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Dijkstra_01;



----------------------------------------------------
--Output:


----------------------------------------------------
