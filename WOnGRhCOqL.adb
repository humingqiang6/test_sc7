with Ada.Text_IO; use Ada.Text_IO;

procedure WOnGRhCOqL is

   task Printer_1;
   task Printer_2;

   task body Printer_1 is
   begin
      for I in 1..10 loop
         Put_Line("Random_Task_A - Message " & Integer'Image(I));
         delay 0.1;
      end loop;
   end Printer_1;

   task body Printer_2 is
   begin
      for I in 1..10 loop
         Put_Line("Random_Task_B - Message " & Integer'Image(I));
         delay 0.1;
      end loop;
   end Printer_2;

begin
   Put_Line("Starting parallel tasks with random naming...");
   delay 2.5;
   Put_Line("All random tasks completed.");
end WOnGRhCOqL;