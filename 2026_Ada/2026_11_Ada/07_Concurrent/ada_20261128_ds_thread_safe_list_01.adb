with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Thread_Safe_List_01 is

   -------------------------------------------------
   --              LIST DECLARATION               --
   -------------------------------------------------

   Capacity : constant := 10;

   type List_Array is
      array (1 .. Capacity) of Integer;

   protected Safe_List is

      entry Insert(Value : Integer);

      function Contains(Value : Integer) return Boolean;

      function Length return Natural;

      function Element(Index : Positive) return Integer;

   private

      Items : List_Array;
      Count : Natural := 0;

   end Safe_List;

   protected body Safe_List is

      entry Insert(Value : Integer)
        when Count < Capacity
      is
      begin

         Count := Count + 1;
         Items(Count) := Value;

      end Insert;

      function Contains(Value : Integer) return Boolean is
      begin

         for Index in 1 .. Count loop

            if Items(Index) = Value then
               return True;
            end if;

         end loop;

         return False;

      end Contains;

      function Length return Natural is
      begin
         return Count;
      end Length;

      function Element(Index : Positive) return Integer is
      begin
         return Items(Index);
      end Element;

   end Safe_List;

begin

   Put_Line("------------------------------------");
   Put_Line("        THREAD SAFE LIST            ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              INSERT ELEMENTS                --
   -------------------------------------------------

   Safe_List.Insert(10);
   Safe_List.Insert(20);
   Safe_List.Insert(30);
   Safe_List.Insert(40);
   Safe_List.Insert(50);

   -------------------------------------------------
   --              DISPLAY LIST                   --
   -------------------------------------------------

   Put_Line("List Elements:");

   for Index in 1 .. Safe_List.Length loop

      Put_Line(
         Integer'Image(Safe_List.Element(Index))
      );

   end loop;

   -------------------------------------------------
   --              SEARCH ELEMENT                 --
   -------------------------------------------------

   Put_Line(
      "Search 30:" &
      Boolean'Image(Safe_List.Contains(30))
   );

   Put_Line(
      "Search 99:" &
      Boolean'Image(Safe_List.Contains(99))
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Thread_Safe_List_01;



----------------------------------------------------
--Output:


----------------------------------------------------
