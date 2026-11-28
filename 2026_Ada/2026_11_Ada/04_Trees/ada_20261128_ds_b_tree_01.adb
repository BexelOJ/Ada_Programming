with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_B_Tree_01 is

   type Node;
   type Node_Access is access Node;

   type Key_Array is
      array (1 .. 3) of Integer;

   type Child_Array is
      array (1 .. 4) of Node_Access;

   type Node is record
      Keys       : Key_Array := (others => 0);
      Children   : Child_Array := (others => null);
      Key_Count  : Natural := 0;
      Is_Leaf    : Boolean := True;
   end record;

   Root : Node_Access := null;

   function Search
     (Current : Node_Access;
      Value   : Integer) return Boolean is

      Index : Positive := 1;

   begin
      if Current = null then
         return False;
      end if;

      while Index <= Current.Key_Count loop

         exit when Value <= Current.Keys(Index);

         Index := Index + 1;

      end loop;

      if Index <= Current.Key_Count and then
         Current.Keys(Index) = Value
      then
         return True;
      end if;

      if Current.Is_Leaf then
         return False;
      end if;

      return Search(Current.Children(Index), Value);
   end Search;

begin

   --------------------------------------------------
   --                CREATE B-TREE                 --
   --------------------------------------------------

   Root := new Node;
   Root.Is_Leaf := False;

   Root.Key_Count := 2;
   Root.Keys(1) := 20;
   Root.Keys(2) := 40;

   Root.Children(1) := new Node;
   Root.Children(2) := new Node;
   Root.Children(3) := new Node;

   Root.Children(1).Key_Count := 2;
   Root.Children(1).Keys(1) := 5;
   Root.Children(1).Keys(2) := 10;

   Root.Children(2).Key_Count := 1;
   Root.Children(2).Keys(1) := 30;

   Root.Children(3).Key_Count := 2;
   Root.Children(3).Keys(1) := 50;
   Root.Children(3).Keys(2) := 60;

   --------------------------------------------------
   --                    SEARCH                    --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("              B-TREE               ");
   Put_Line("------------------------------------");

   if Search(Root, 30) then
      Put_Line("30 found.");
   else
      Put_Line("30 not found.");
   end if;

   if Search(Root, 70) then
      Put_Line("70 found.");
   else
      Put_Line("70 not found.");
   end if;

   Put_Line("------------------------------------");

end Ada_20261128_DS_B_Tree_01;



----------------------------------------------------
--Output:


----------------------------------------------------
