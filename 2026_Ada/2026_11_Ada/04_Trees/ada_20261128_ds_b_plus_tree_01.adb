with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_B_Plus_Tree_01 is

   type Leaf_Node;
   type Leaf_Access is access Leaf_Node;

   type Key_Array is
      array (1 .. 3) of Integer;

   type Leaf_Node is record
      Keys  : Key_Array := (others => 0);
      Count : Natural := 0;
      Next  : Leaf_Access := null;
   end record;

   First_Leaf : Leaf_Access := null;
   Second_Leaf : Leaf_Access := null;

   function Search(Value : Integer) return Boolean is
      Current : Leaf_Access := First_Leaf;
   begin
      while Current /= null loop

         for Index in 1 .. Current.Count loop

            if Current.Keys(Index) = Value then
               return True;
            end if;

         end loop;

         Current := Current.Next;

      end loop;

      return False;
   end Search;

   procedure Display_Leaves is
      Current : Leaf_Access := First_Leaf;
   begin
      while Current /= null loop

         for Index in 1 .. Current.Count loop
            Put(Integer'Image(Current.Keys(Index)));
         end loop;

         Put(" -> ");

         Current := Current.Next;

      end loop;

      Put_Line("NULL");
   end Display_Leaves;

begin

   --------------------------------------------------
   --                 CREATE LEAVES               --
   --------------------------------------------------

   First_Leaf := new Leaf_Node;
   Second_Leaf := new Leaf_Node;

   First_Leaf.Count := 3;
   First_Leaf.Keys := (10, 20, 30);

   Second_Leaf.Count := 3;
   Second_Leaf.Keys := (40, 50, 60);

   First_Leaf.Next := Second_Leaf;

   --------------------------------------------------
   --                    DISPLAY                   --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("              B+ TREE              ");
   Put_Line("------------------------------------");

   Put("Leaf Chain: ");

   Display_Leaves;

   if Search(50) then
      Put_Line("50 found.");
   else
      Put_Line("50 not found.");
   end if;

   if Search(70) then
      Put_Line("70 found.");
   else
      Put_Line("70 not found.");
   end if;

   Put_Line("------------------------------------");

end Ada_20261128_DS_B_Plus_Tree_01;



----------------------------------------------------
--Output:


----------------------------------------------------
