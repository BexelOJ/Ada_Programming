
with Ada.Text_IO;
use Ada.Text_IO;

procedure Ada_20261128_DS_Variant_Record_01 is

   -------------------------------------------------
   --           VARIANT RECORD DECLARATION        --
   -------------------------------------------------

   type Shape_Kind is
      (Circle, Rectangle);

   type Shape (Kind : Shape_Kind) is record

      case Kind is

         when Circle =>
            Radius : Float;

         when Rectangle =>
            Width  : Float;
            Height : Float;

      end case;

   end record;

   Circle_Shape : Shape(Kind => Circle);
   Rectangle_Shape : Shape(Kind => Rectangle);

   -------------------------------------------------
   --             FUNCTION DECLARATION            --
   -------------------------------------------------

   function Calculate_Area
      (Item : Shape) return Float
   is
   begin

      case Item.Kind is

         when Circle =>
            return 3.14 * Item.Radius ** 2;

         when Rectangle =>
            return Item.Width * Item.Height;

      end case;

   end Calculate_Area;

begin

   -------------------------------------------------
   --                PROGRAM HEADER               --
   -------------------------------------------------

   Put_Line("------------------------------------");
   Put_Line("          VARIANT RECORD          ");
   Put_Line("------------------------------------");

   -------------------------------------------------
   --                CIRCLE DATA                  --
   -------------------------------------------------

   Circle_Shape.Radius := 5.0;

   Put_Line("Shape: CIRCLE");

   Put_Line(
      "Radius:" & Float'Image(Circle_Shape.Radius)
   );

   Put_Line(
      "Area:" &
      Float'Image(Calculate_Area(Circle_Shape))
   );

   -------------------------------------------------
   --              RECTANGLE DATA                --
   -------------------------------------------------

   Rectangle_Shape.Width := 10.0;
   Rectangle_Shape.Height := 5.0;

   Put_Line("------------------------------------");
   Put_Line("Shape: RECTANGLE");

   Put_Line(
      "Width:" &
      Float'Image(Rectangle_Shape.Width)
   );

   Put_Line(
      "Height:" &
      Float'Image(Rectangle_Shape.Height)
   );

   Put_Line(
      "Area:" &
      Float'Image(Calculate_Area(Rectangle_Shape))
   );

   -------------------------------------------------
   --                PROGRAM FOOTER               --
   -------------------------------------------------

   Put_Line("------------------------------------");

end Ada_20261128_DS_Variant_Record_01;



----------------------------------------------------
--Output:


----------------------------------------------------
