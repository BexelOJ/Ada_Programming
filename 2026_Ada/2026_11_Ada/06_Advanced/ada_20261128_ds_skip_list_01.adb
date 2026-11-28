with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Skip_List_01 is

   -------------------------------------------------
   --              SKIP LIST                      --
   -------------------------------------------------

   Max_Level : constant := 3;
   Max_Nodes : constant := 10;

   type Link_Array is
      array (1 .. Max_Level) of Natural;

   type Node_Record is record
      Value : Integer := 0;
      Level : Natural := 0;
      Next  : Link_Array := (others => 0);
   end record;

   type Node_Array is
      array (0 .. Max_Nodes) of Node_Record;

   Nodes : Node_Array;

   Node_Count : Natural := 0;

   -------------------------------------------------
   --              INSERT NODE                    --
   -------------------------------------------------

   procedure Insert(Value : Integer; Level : Positive) is

      Current : Natural := 0;
      Update  : Link_Array := (others => 0);
      New_Node : Natural;

   begin

      for L in reverse 1 .. Max_Level loop

         while Nodes(Current).Next(L) /= 0
           and then
             Nodes(Nodes(Current).Next(L)).Value < Value
         loop

            Current := Nodes(Current).Next(L);

         end loop;

         Update(L) := Current;

      end loop;

      Node_Count := Node_Count + 1;
      New_Node := Node_Count;

      Nodes(New_Node).Value := Value;
      Nodes(New_Node).Level := Level;

      for L in 1 .. Level loop

         Nodes(New_Node).Next(L) :=
            Nodes(Update(L)).Next(L);

         Nodes(Update(L)).Next(L) := New_Node;

      end loop;

   end Insert;

   -------------------------------------------------
   --              DISPLAY LEVEL                  --
   -------------------------------------------------

begin

   Put_Line("------------------------------------");
   Put_Line("           SKIP LIST                ");
   Put_Line("------------------------------------");

   Insert(10, 1);
   Insert(20, 2);
   Insert(30, 3);
   Insert(40, 1);
   Insert(50, 2);

   for Level in reverse 1 .. Max_Level loop

      Put("Level" & Positive'Image(Level) & ": ");

      declare
         Current : Natural := Nodes(0).Next(Level);
      begin

         while Current /= 0 loop

            Put(Integer'Image(Nodes(Current).Value));

            Current := Nodes(Current).Next(Level);

         end loop;

      end;

      New_Line;

   end loop;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Skip_List_01;



----------------------------------------------------
--Output:


----------------------------------------------------
