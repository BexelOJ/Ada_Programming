with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Floyd_Warshall_01 is

   -------------------------------------------------
   --              GRAPH DECLARATION              --
   -------------------------------------------------

   Vertices : constant := 4;
   Infinity : constant := 100_000;

   type Matrix_Type is
      array (1 .. Vertices, 1 .. Vertices) of Integer;

   Distance : Matrix_Type :=
      (
         (0, 5, Infinity, 10),
         (Infinity, 0, 3, Infinity),
         (Infinity, Infinity, 0, 1),
         (Infinity, Infinity, Infinity, 0)
      );

begin

   Put_Line("------------------------------------");
   Put_Line("       FLOYD-WARSHALL               ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              SHORTEST PATHS                 --
   -------------------------------------------------

   for Intermediate in 1 .. Vertices loop

      for Source in 1 .. Vertices loop

         for Destination in 1 .. Vertices loop

            if Distance(Source, Intermediate) /= Infinity
              and Distance(Intermediate, Destination) /= Infinity
            then

               if Distance(Source, Intermediate) +
                 Distance(Intermediate, Destination)
                 < Distance(Source, Destination)
               then

                  Distance(Source, Destination) :=
                     Distance(Source, Intermediate) +
                     Distance(Intermediate, Destination);

               end if;

            end if;

         end loop;

      end loop;

   end loop;

   -------------------------------------------------
   --              DISPLAY MATRIX                 --
   -------------------------------------------------

   for Row in 1 .. Vertices loop

      for Column in 1 .. Vertices loop

         if Distance(Row, Column) = Infinity then
            Put(" INF");
         else
            Put(Integer'Image(Distance(Row, Column)));
         end if;

      end loop;

      New_Line;

   end loop;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Floyd_Warshall_01;



----------------------------------------------------
--Output:


----------------------------------------------------
