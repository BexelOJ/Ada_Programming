with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Bloom_Filter_01 is

   -------------------------------------------------
   --              FILTER DECLARATION             --
   -------------------------------------------------

   Size : constant := 20;

   type Bit_Array is array (1 .. Size) of Boolean;

   Filter : Bit_Array := (others => False);

   -------------------------------------------------
   --              HASH FUNCTIONS                 --
   -------------------------------------------------

   function Hash_One(Key : Integer) return Positive is
   begin
      return Positive(
         abs(Key mod Size) + 1
      );
   end Hash_One;

   function Hash_Two(Key : Integer) return Positive is
   begin
      return Positive(
         abs((Key * 7 + 3) mod Size) + 1
      );
   end Hash_Two;

   -------------------------------------------------
   --              INSERT KEY                     --
   -------------------------------------------------

   procedure Insert(Key : Integer) is
   begin
      Filter(Hash_One(Key)) := True;
      Filter(Hash_Two(Key)) := True;
   end Insert;

   -------------------------------------------------
   --              CHECK KEY                      --
   -------------------------------------------------

   function May_Contain(Key : Integer) return Boolean is
   begin
      return Filter(Hash_One(Key))
        and Filter(Hash_Two(Key));
   end May_Contain;

begin

   Put_Line("------------------------------------");
   Put_Line("          BLOOM FILTER              ");
   Put_Line("------------------------------------");

   Insert(10);
   Insert(25);
   Insert(42);

   Put_Line(
      "10 present:" &
      Boolean'Image(May_Contain(10))
   );

   Put_Line(
      "25 present:" &
      Boolean'Image(May_Contain(25))
   );

   Put_Line(
      "99 present:" &
      Boolean'Image(May_Contain(99))
   );

   Put_Line("------------------------------------");

end Ada_20261128_DS_Bloom_Filter_01;



----------------------------------------------------
--Output:


----------------------------------------------------
