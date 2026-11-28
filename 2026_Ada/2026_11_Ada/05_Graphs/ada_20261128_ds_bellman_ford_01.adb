with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Bellman_Ford_01 is

   -------------------------------------------------
   --              GRAPH DECLARATION              --
   -------------------------------------------------

   Vertices : constant := 5;
   Edges    : constant := 8;
   Infinity : constant := 100_000;

   type Edge_Record is record
      Source      : Positive;
      Destination : Positive;
      Weight      : Integer;
   end record;

   type Edge_Array is
      array (1 .. Edges) of Edge_Record;

   Graph : constant Edge_Array :=
      (
         (1, 2, -1),
         (1, 3, 4),
         (2, 3, 3),
         (2, 4, 2),
         (2, 5, 2),
         (4, 2, 1),
         (4, 3, 5),
         (5, 4, -3)
      );

   type Distance_Array is
      array (1 .. Vertices) of Integer;

   Distance : Distance_Array := (others => Infinity);

   -------------------------------------------------
   --              ALGORITHM                      --
   -------------------------------------------------

   Negative_Cycle : Boolean := False;

begin

   Put_Line("------------------------------------");
   Put_Line("       BELLMAN-FORD ALGORITHM       ");
   Put_Line("------------------------------------");

   Distance(1) := 0;

   for Pass in 1 .. Vertices - 1 loop

      for Index in Graph'Range loop

         declare
            U : constant Positive :=
               Graph(Index).Source;

            V : constant Positive :=
               Graph(Index).Destination;

            W : constant Integer :=
               Graph(Index).Weight;

         begin

            if Distance(U) /= Infinity then

               if Distance(U) + W < Distance(V) then

                  Distance(V) := Distance(U) + W;

               end if;

            end if;

         end;

      end loop;

   end loop;

   -------------------------------------------------
   --              NEGATIVE CYCLE CHECK           --
   -------------------------------------------------

   for Index in Graph'Range loop

      declare
         U : constant Positive :=
            Graph(Index).Source;

         V : constant Positive :=
            Graph(Index).Destination;

         W : constant Integer :=
            Graph(Index).Weight;

      begin

         if Distance(U) /= Infinity then

            if Distance(U) + W < Distance(V) then
               Negative_Cycle := True;
            end if;

         end if;

      end;

   end loop;

   -------------------------------------------------
   --              DISPLAY RESULTS                --
   -------------------------------------------------

   if Negative_Cycle then

      Put_Line("Negative cycle detected!");

   else

      for Vertex in Distance'Range loop

         Put("Vertex" & Positive'Image(Vertex));
         Put(" Distance:");

         if Distance(Vertex) = Infinity then
            Put_Line(" Unreachable");
         else
            Put_Line(Integer'Image(Distance(Vertex)));
         end if;

      end loop;

   end if;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Bellman_Ford_01;



----------------------------------------------------
--Output:


----------------------------------------------------
