with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Suffix_Tree_01 is

   -------------------------------------------------
   --              TRIE DECLARATION               --
   -------------------------------------------------

   Max_Nodes : constant := 100;
   Alphabet  : constant := 26;

   type Child_Array is
      array (1 .. Alphabet) of Natural;

   type Node_Record is record
      Children : Child_Array := (others => 0);
      Is_End   : Boolean := False;
   end record;

   type Node_Array is
      array (1 .. Max_Nodes) of Node_Record;

   Nodes : Node_Array;

   Node_Count : Natural := 1;

   -------------------------------------------------
   --              CHARACTER INDEX               --
   -------------------------------------------------

   function Char_Index(C : Character) return Positive is
   begin
      return Character'Pos(C) -
             Character'Pos('A') + 1;
   end Char_Index;

   -------------------------------------------------
   --              INSERT SUFFIX                  --
   -------------------------------------------------

   procedure Insert(Value : String) is

      Current : Positive := 1;
      Index   : Positive;

   begin

      for Position in Value'Range loop

         Index := Char_Index(Value(Position));

         if Nodes(Current).Children(Index) = 0 then

            Node_Count := Node_Count + 1;

            Nodes(Current).Children(Index) := Node_Count;

         end if;

         Current := Nodes(Current).Children(Index);

      end loop;

      Nodes(Current).Is_End := True;

   end Insert;

   -------------------------------------------------
   --              SEARCH SUBSTRING               --
   -------------------------------------------------

   function Search(Value : String) return Boolean is

      Current : Positive := 1;
      Index   : Positive;

   begin

      for Position in Value'Range loop

         Index := Char_Index(Value(Position));

         if Nodes(Current).Children(Index) = 0 then
            return False;
         end if;

         Current := Nodes(Current).Children(Index);

      end loop;

      return True;

   end Search;

   -------------------------------------------------
   --              BUILD SUFFIX TRIE              --
   -------------------------------------------------

   Text_Value : constant String := "BANANA";

begin

   Put_Line("------------------------------------");
   Put_Line("        SUFFIX TREE DEMO            ");
   Put_Line("------------------------------------");

   for Start in Text_Value'Range loop

      Insert(Text_Value(Start .. Text_Value'Last));

   end loop;

   Put_Line(
      "Search ANA:" &
      Boolean'Image(Search("ANA"))
   );

   Put_Line(
      "Search NAN:" &
      Boolean'Image(Search("NAN"))
   );

   Put_Line(
      "Search CAT:" &
      Boolean'Image(Search("CAT"))
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Suffix_Tree_01;



----------------------------------------------------
--Output:


----------------------------------------------------
