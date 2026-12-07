
with Ada.Text_IO;
with Ada.Integer_Text_IO;

procedure Main is

   A, B : Integer;
   Result : Integer;

begin

   Ada.Text_IO.Put("Enter first integer: ");
   Ada.Integer_Text_IO.Get(A);

   Ada.Text_IO.Put("Enter second integer: ");
   Ada.Integer_Text_IO.Get(B);

   Result := A + B;

   Ada.Text_IO.Put("Sum = ");
   Ada.Integer_Text_IO.Put(Result);
   Ada.Text_IO.New_Line;

end Main;

