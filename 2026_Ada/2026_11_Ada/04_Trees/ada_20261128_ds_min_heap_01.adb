with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Min_Heap_01 is

   Capacity : constant Positive := 20;

   type Heap_Array is
      array (Positive range 1 .. Capacity)
      of Integer;

   Heap : Heap_Array := (others => 0);
   Size : Natural := 0;

   procedure Insert(Value : Integer) is
      Index  : Positive;
      Parent : Positive;
      Temp   : Integer;
   begin
      if Size = Capacity then
         Put_Line("Heap is full.");
         return;
      end if;

      Size := Size + 1;
      Index := Size;

      Heap(Index) := Value;

      while Index > 1 loop

         Parent := Index / 2;

         exit when Heap(Parent) <= Heap(Index);

         Temp := Heap(Parent);
         Heap(Parent) := Heap(Index);
         Heap(Index) := Temp;

         Index := Parent;

      end loop;
   end Insert;

   procedure Display is
   begin
      for Index in 1 .. Size loop
         Put(Integer'Image(Heap(Index)));
      end loop;

      New_Line;
   end Display;

begin

   --------------------------------------------------
   --                    INSERT                    --
   --------------------------------------------------

   Insert(40);
   Insert(20);
   Insert(60);
   Insert(10);
   Insert(50);
   Insert(30);

   --------------------------------------------------
   --                    DISPLAY                   --
   --------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("              MIN HEAP             ");
   Put_Line("------------------------------------");

   Put("Heap:");

   Display;

   Put_Line(
      "Minimum Value:" &
      Integer'Image(Heap(1))
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Min_Heap_01;



----------------------------------------------------
--Output:


----------------------------------------------------
