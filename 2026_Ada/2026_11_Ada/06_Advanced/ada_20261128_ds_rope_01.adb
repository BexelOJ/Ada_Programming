with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Rope_01 is

   -------------------------------------------------
   --              ROPE DECLARATION               --
   -------------------------------------------------

   type Rope_Node;
   type Rope_Access is access Rope_Node;

   type Rope_Node is record
      Text   : String(1 .. 20);
      Length : Natural := 0;
      Left   : Rope_Access := null;
      Right  : Rope_Access := null;
   end record;

   Root : Rope_Access := null;

   -------------------------------------------------
   --              CREATE LEAF                    --
   -------------------------------------------------

   function Create_Leaf(Value : String) return Rope_Access is

      Node : constant Rope_Access := new Rope_Node;

   begin

      Node.Length := Value'Length;

      for Index in Value'Range loop

         Node.Text(Index - Value'First + 1) :=
            Value(Index);

      end loop;

      return Node;

   end Create_Leaf;

   -------------------------------------------------
   --              DISPLAY ROPE                   --
   -------------------------------------------------

   procedure Display(Node : Rope_Access) is
   begin

      if Node = null then
         return;
      end if;

      if Node.Left = null and Node.Right = null then

         for Index in 1 .. Node.Length loop
            Put(Node.Text(Index));
         end loop;

      else

         Display(Node.Left);
         Display(Node.Right);

      end if;

   end Display;

begin

   Put_Line("------------------------------------");
   Put_Line("             ROPE                   ");
   Put_Line("------------------------------------");

   Root := new Rope_Node;

   Root.Left  := Create_Leaf("Hello ");
   Root.Right := Create_Leaf("Ada!");

   Root.Length := Root.Left.Length;

   Put("Rope Text: ");
   Display(Root);

   New_Line;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Rope_01;



----------------------------------------------------
--Output:


----------------------------------------------------
