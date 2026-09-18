pragma Ada_2022;

with Ada.Assertions; use Ada.Assertions;
with Ada.Text_IO; use Ada.Text_IO;
with Requeue_Demo;

procedure Tests is
begin
   Assert (Requeue_Demo.Submit_And_Finish);
   Put_Line ("PASS requeue Submit -> Finish");
   Put_Line ("All Requeue topic tests passed.");
end Tests;
