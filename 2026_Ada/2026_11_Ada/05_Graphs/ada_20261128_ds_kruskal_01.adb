with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Kruskal_01 is

   -------------------------------------------------
   --              GRAPH DECLARATION              --
   -------------------------------------------------

   Vertices : constant := 4;
   Edges    : constant := 5;

   type Edge_Record is record
      U      : Positive;
      V      : Positive;
      Weight : Natural;
   end record;

   type Edge_Array is
      array (1 .. Edges) of Edge_Record;

   Graph : Edge_Array :=
      (
         (1, 2, 10),
         (1, 3, 6),
         (1, 4, 5),
         (2, 4, 15),
         (3, 4, 4)
      );

   type Parent_Array is
      array (1 .. Vertices) of Positive;

   Parent : Parent_Array := (1, 2, 3, 4);

   -------------------------------------------------
   --              DISJOINT SET                   --
   -------------------------------------------------

   function Find(X : Positive) return Positive is
   begin

      if Parent(X) /= X then
         Parent(X) := Find(Parent(X));
      end if;

      return Parent(X);

   end Find;

   procedure Union(A, B : Positive) is
      Root_A : constant Positive := Find(A);
      Root_B : constant Positive := Find(B);
   begin

      Parent(Root_A) := Root_B;

   end Union;

   -------------------------------------------------
   --              SORT EDGES                      --
   -------------------------------------------------

   Temp : Edge_Record;

   Total_Weight : Natural := 0;
   Selected     : Natural := 0;

begin

   Put_Line("------------------------------------");
   Put_Line("       KRUSKAL ALGORITHM            ");
   Put_Line("------------------------------------");

   for I in 1 .. Edges - 1 loop

      for J in I + 1 .. Edges loop

         if Graph(J).Weight < Graph(I).Weight then

            Temp := Graph(I);
            Graph(I) := Graph(J);
            Graph(J) := Temp;

         end if;

      end loop;

   end loop;

   -------------------------------------------------
   --              BUILD MST                      --
   -------------------------------------------------

   for Index in Graph'Range loop

      if Find(Graph(Index).U) /=
        Find(Graph(Index).V)
      then

         Union(Graph(Index).U, Graph(Index).V);

         Put(
            Positive'Image(Graph(Index).U) &
            " - " &
            Positive'Image(Graph(Index).V)
         );

         Put_Line(
            " Weight:" &
            Natural'Image(Graph(Index).Weight)
         );

         Total_Weight :=
            Total_Weight + Graph(Index).Weight;

         Selected := Selected + 1;

         exit when Selected = Vertices - 1;

      end if;

   end loop;

   Put_Line("MST Weight:" & Natural'Image(Total_Weight));

   Put_Line("------------------------------------");

end Ada_20261128_DS_Kruskal_01;



----------------------------------------------------
--Output:


----------------------------------------------------
