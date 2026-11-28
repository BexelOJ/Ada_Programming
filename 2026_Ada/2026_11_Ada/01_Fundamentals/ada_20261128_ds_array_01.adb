with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Array_01 is

   -------------------------------------------------
   --            ARRAY DECLARATION                --
   -------------------------------------------------

   type Integer_Array is
      array (Positive range <>) of Integer;

   Numbers : Integer_Array(1 .. 5) :=
      (10, 20, 30, 40, 50);

   -------------------------------------------------
   --           VARIABLE DECLARATION              --
   -------------------------------------------------

   Sum        : Integer := 0;
   Minimum    : Integer := Numbers(Numbers'First);
   Maximum    : Integer := Numbers(Numbers'First);
   Even_Count : Natural := 0;
   Odd_Count  : Natural := 0;

begin

   -------------------------------------------------
   --             PROGRAM HEADER                  --
   -------------------------------------------------
----------------------------------------------------
   Put_Line("------------------------------------");
   Put_Line("       ADA DATA STRUCTURES          ");
   Put_Line("       PROGRAM 01 - ARRAYS          ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --             ARRAY TRAVERSAL                 --
   -------------------------------------------------

   Put_Line("Array Elements:");
   Put_Line("------------------------------------");

   for Index in Numbers'Range loop

      Put_Line(
         "Index:" & Integer'Image(Index) &
         " | Value:" &
         Integer'Image(Numbers(Index))
      );

      Sum := Sum + Numbers(Index);

      if Numbers(Index) < Minimum then
         Minimum := Numbers(Index);
      end if;

      if Numbers(Index) > Maximum then
         Maximum := Numbers(Index);
      end if;

      if Numbers(Index) mod 2 = 0 then
         Even_Count := Even_Count + 1;
      else
         Odd_Count := Odd_Count + 1;
      end if;

   end loop;

----------------------------------------------------
--                ARRAY STATISTICS                --
----------------------------------------------------

   Put_Line("------------------------------------");

   Put_Line(
      "Number of Elements:" &
      Integer'Image(Numbers'Length)
   );

   Put_Line(
      "First Index:" &
      Integer'Image(Numbers'First)
   );

   Put_Line(
      "Last Index:" &
      Integer'Image(Numbers'Last)
   );

   Put_Line("Sum:" & Integer'Image(Sum));
   Put_Line("Minimum:" & Integer'Image(Minimum));
   Put_Line("Maximum:" & Integer'Image(Maximum));

   Put_Line(
      "Average:" &
      Integer'Image(Sum / Numbers'Length)
   );

   Put_Line("Even Count:" & Natural'Image(Even_Count));
   Put_Line("Odd Count:" & Natural'Image(Odd_Count));

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Array_01;



----------------------------------------------------
-- Output:

-- ========================================
--        ADA DATA STRUCTURES
--        PROGRAM 01 - ARRAYS
-- ========================================
-- Array Elements:
-- Index:  1 | Value:  10
-- Index:  2 | Value:  20
-- Index:  3 | Value:  30
-- Index:  4 | Value:  40
-- Index:  5 | Value:  50
-- ----------------------------------------
-- Number of Elements: 5
-- First Index: 1
-- Last Index: 5
-- Sum: 150
-- Minimum: 10
-- Maximum: 50
-- Average: 30
-- Even Count: 5
-- Odd Count: 0
-- ========================================

----------------------------------------------------
