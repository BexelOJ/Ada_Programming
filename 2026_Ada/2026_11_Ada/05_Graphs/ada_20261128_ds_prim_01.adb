with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Prim_01 is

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

   Key    : Integer_Array := (others => Infinity);
   Parent : Integer_Array := (others => -1);
   In_MST : Boolean_Array := (others => False);

   -------------------------------------------------
   --              ADD EDGE                        --
   -------------------------------------------------

   procedure Add_Edge(A, B : Positive; W : Natural) is
   begin
      Graph(A, B) := W;
      Graph(B, A) := W;
   end Add_Edge;

   -------------------------------------------------
   --              PRIM ALGORITHM                  --
   -------------------------------------------------

   Current : Positive;
   Minimum : Integer;

   Total_Weight : Natural := 0;

begin

   Put_Line("------------------------------------");
   Put_Line("       PRIM ALGORITHM               ");
   Put_Line("------------------------------------");

   Add_Edge(1, 2, 2);
   Add_Edge(1, 3, 3);
   Add_Edge(2, 3, 1);
   Add_Edge(2, 4, 4);
   Add_Edge(3, 4, 5);
   Add_Edge(3, 5, 6);
   Add_Edge(4, 5, 7);

   Key(1) := 0;

   for Pass in 1 .. Vertices loop

      Current := 1;
      Minimum := Infinity;

      for Vertex in 1 .. Vertices loop

         if not In_MST(Vertex)
           and Key(Vertex) < Minimum
         then

            Minimum := Key(Vertex);
            Current := Vertex;

         end if;

      end loop;

      if Minimum = Infinity then
         exit;
      end if;

      In_MST(Current) := True;

      for Neighbor in 1 .. Vertices loop

         if Graph(Current, Neighbor) > 0
           and not In_MST(Neighbor)
         then

            if Integer(Graph(Current, Neighbor)) <
              Key(Neighbor)
            then

               Key(Neighbor) :=
                  Integer(Graph(Current, Neighbor));

               Parent(Neighbor) := Current;

            end if;

         end if;

      end loop;

   end loop;

   -------------------------------------------------
   --              DISPLAY MST                    --
   -------------------------------------------------

   for Vertex in 2 .. Vertices loop

      if Parent(Vertex) /= -1 then

         Put(
            Positive'Image(Positive(Parent(Vertex))) &
            " - " &
            Positive'Image(Vertex)
         );

         Put_Line(" Weight:" & Integer'Image(Key(Vertex)));

         Total_Weight :=
            Total_Weight + Natural(Key(Vertex));

      end if;

   end loop;

   Put_Line("MST Weight:" & Natural'Image(Total_Weight));

   Put_Line("------------------------------------");

end Ada_20261128_DS_Prim_01;



----------------------------------------------------
--Output:


----------------------------------------------------
