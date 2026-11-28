with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Trie_01 is

   type Node;
   type Node_Access is access Node;

   type Child_Array is
      array (1 .. 26) of Node_Access;

   type Node is record
      Children : Child_Array := (others => null);
      Is_End   : Boolean := False;
   end record;

   Root : Node_Access := new Node;

   function Letter_Index
     (Letter : Character) return Positive is
   begin
      return Character'Pos(Letter) -
             Character'Pos('a') + 1;
   end Letter_Index;

   procedure Insert(Word : String) is
      Current : Node_Access := Root;
      Index   : Positive;
   begin
      for Position in Word'Range loop

         Index := Letter_Index(Word(Position));

         if Current.Children(Index) = null then

            Current.Children(Index) := new Node;

         end if;

         Current := Current.Children(Index);

      end loop;

      Current.Is_End := True;
   end Insert;

   function Search(Word : String) return Boolean is
      Current : Node_Access := Root;
      Index   : Positive;
   begin
      for Position in Word'Range loop

         Index := Letter_Index(Word(Position));

         if Current.Children(Index) = null then
            return False;
         end if;

         Current := Current.Children(Index);

      end loop;

      return Current.Is_End;
   end Search;

begin

   --------------------------------------------------
   --                    INSERT                    --
   --------------------------------------------------

   Insert("apple");
   Insert("app");
   Insert("bat");
   Insert("ball");
   Insert("book");

   --------------------------------------------------
   --                    SEARCH                    --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("                TRIE                ");
   Put_Line("------------------------------------");

   if Search("apple") then
      Put_Line("apple: Found");
   else
      Put_Line("apple: Not Found");
   end if;

   if Search("app") then
      Put_Line("app: Found");
   else
      Put_Line("app: Not Found");
   end if;

   if Search("ap") then
      Put_Line("ap: Found");
   else
      Put_Line("ap: Not Found");
   end if;

   if Search("ball") then
      Put_Line("ball: Found");
   else
      Put_Line("ball: Not Found");
   end if;

   Put_Line("------------------------------------");

end Ada_20261128_DS_Trie_01;



----------------------------------------------------
--Output:


----------------------------------------------------
