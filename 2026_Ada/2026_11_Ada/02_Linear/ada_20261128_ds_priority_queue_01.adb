with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Priority_Queue_01 is

   -------------------------------------------------
   --           PRIORITY QUEUE DECLARATION        --
   -------------------------------------------------

   Capacity : constant Positive := 5;

   type Queue_Item is record
      Value    : Integer;
      Priority : Natural;
   end record;

   type Queue_Array is
      array (1 .. Capacity) of Queue_Item;

   Queue : Queue_Array;
   Count : Natural := 0;

   -------------------------------------------------
   --              INSERT OPERATION               --
   -------------------------------------------------

   procedure Insert
      (Value : Integer; Priority : Natural)
   is
      Position : Natural := Count + 1;
   begin
      if Count = Capacity then
         Put_Line("Priority Queue is full.");
         return;
      end if;

      while Position > 1 loop

         exit when
            Queue(Position - 1).Priority >= Priority;

         Queue(Position) := Queue(Position - 1);
         Position := Position - 1;

      end loop;

      Queue(Position) :=
         (Value => Value, Priority => Priority);

      Count := Count + 1;
   end Insert;

   -------------------------------------------------
   --              REMOVE OPERATION               --
   -------------------------------------------------

   procedure Remove is
   begin
      if Count = 0 then
         Put_Line("Priority Queue is empty.");
         return;
      end if;

      Put_Line(
         "Removed Value:" &
         Integer'Image(Queue(1).Value)
      );

      for Index in 1 .. Count - 1 loop
         Queue(Index) := Queue(Index + 1);
      end loop;

      Count := Count - 1;
   end Remove;

   -------------------------------------------------
   --                DISPLAY QUEUE                --
   -------------------------------------------------

   procedure Display is
   begin
      if Count = 0 then
         Put_Line("Priority Queue is empty.");
         return;
      end if;

      for Index in 1 .. Count loop

         Put_Line(
            "Value:" &
            Integer'Image(Queue(Index).Value) &
            " | Priority:" &
            Natural'Image(Queue(Index).Priority)
         );

      end loop;
   end Display;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("          PRIORITY QUEUE           ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --              INSERT ELEMENTS                --
   -------------------------------------------------

   Insert(100, 1);
   Insert(200, 3);
   Insert(300, 2);
   Insert(400, 5);
   Insert(500, 4);

   -------------------------------------------------
   --                DISPLAY QUEUE                --
   -------------------------------------------------

   Put_Line("Priority Queue Elements:");
   Display;

   -------------------------------------------------
   --              REMOVE ELEMENT                 --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Remove;

   Put_Line("After Removal:");
   Display;

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Priority_Queue_01;



----------------------------------------------------
--Output:


----------------------------------------------------
