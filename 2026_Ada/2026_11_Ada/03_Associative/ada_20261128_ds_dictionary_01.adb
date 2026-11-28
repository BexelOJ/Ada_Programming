with Ada.Text_IO;
use Ada.Text_IO;

with Ada.Strings;
with Ada.Strings.Fixed;

procedure Ada_20261128_DS_Dictionary_01 is

   -------------------------------------------------
   --            DICTIONARY DECLARATION            --
   -------------------------------------------------

   Capacity : constant Positive := 10;

   subtype Word is String(1 .. 12);

   type Dictionary_Entry is record
      Key     : Word;
      Meaning : Word;
   end record;

   type Dictionary_Array is
      array (1 .. Capacity) of Dictionary_Entry;

   Dictionary : Dictionary_Array;
   Count      : Natural := 0;

   -------------------------------------------------
   --             STRING CONVERSION               --
   -------------------------------------------------

   function Make_Word (Value : String) return Word is
      Result : Word := (others => ' ');
      Length : constant Natural :=
         Natural'Min(Value'Length, Word'Length);
   begin
      Result(1 .. Length) := Value(Value'First ..
         Value'First + Length - 1);

      return Result;
   end Make_Word;

   -------------------------------------------------
   --               SEARCH OPERATION              --
   -------------------------------------------------

   function Find (Key : Word) return Natural is
   begin
      for Index in 1 .. Count loop
         if Dictionary(Index).Key = Key then
            return Index;
         end if;
      end loop;

      return 0;
   end Find;

   -------------------------------------------------
   --               INSERT OPERATION              --
   -------------------------------------------------

   procedure Insert
      (Key : String; Meaning : String)
   is
      Normalized_Key : constant Word := Make_Word(Key);
      Position : constant Natural := Find(Normalized_Key);
   begin
      if Position /= 0 then
         Dictionary(Position).Meaning :=
            Make_Word(Meaning);

         Put_Line("Dictionary entry updated.");
         return;
      end if;

      if Count = Capacity then
         Put_Line("Dictionary is full.");
         return;
      end if;

      Count := Count + 1;

      Dictionary(Count) :=
         (Key => Normalized_Key,
          Meaning => Make_Word(Meaning));
   end Insert;

   -------------------------------------------------
   --               SEARCH OPERATION              --
   -------------------------------------------------

   procedure Search (Key : String) is
      Normalized_Key : constant Word := Make_Word(Key);
      Position : constant Natural := Find(Normalized_Key);
   begin
      if Position = 0 then
         Put_Line("Word not found.");
      else
         Put_Line(
            "Meaning: " &
            Ada.Strings.Fixed.Trim(
               Dictionary(Position).Meaning,
               Ada.Strings.Both
            )
         );
      end if;
   end Search;

   -------------------------------------------------
   --              DISPLAY DICTIONARY             --
   -------------------------------------------------

   procedure Display is
   begin
      for Index in 1 .. Count loop

         Put_Line(
            Ada.Strings.Fixed.Trim(
               Dictionary(Index).Key,
               Ada.Strings.Both
            ) &
            " : " &
            Ada.Strings.Fixed.Trim(
               Dictionary(Index).Meaning,
               Ada.Strings.Both
            )
         );

      end loop;
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("            DICTIONARY             ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              INSERT WORDS                   --
   -------------------------------------------------

   Insert("Ada", "Programming");
   Insert("Kernel", "Core");
   Insert("Memory", "Storage");
   Insert("Queue", "FIFO");

   -------------------------------------------------
   --            DISPLAY DICTIONARY               --
   -------------------------------------------------

   Put_Line("Dictionary Entries:");
   Display;

   -------------------------------------------------
   --               SEARCH WORD                   --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("Searching for Ada:");

   Search("Ada");

   -------------------------------------------------
   --               UPDATE WORD                   --
   -------------------------------------------------

   Put_Line("------------------------------------");

   Insert("Kernel", "Core Engine");
   Search("Kernel");

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Dictionary_01;



----------------------------------------------------
--Output:


----------------------------------------------------
