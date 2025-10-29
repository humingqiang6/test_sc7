with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;
with Ada.Task_Identification;

procedure yxqppsocle is
   task type Printer_Task;
   
   task body Printer_Task is
      Seed : Ada.Numerics.Float_Random.Generator;
      Rand_Num : Float;
      Counter : Integer := 1;
   begin
      loop
         Rand_Num := Ada.Numerics.Float_Random.Random(Seed);
         Put("Task ");
         Put(Ada.Task_Identification.Image(Ada.Task_Identification.Current_Task));
         Put(" - Message ");
         Put(Counter);
         Put(" - Random: ");
         Ada.Float_Text_IO.Put(Rand_Num, 2, 2, 0);
         New_Line;
         
         delay Rand_Num; -- Random delay between messages
         
         Counter := Counter + 1;
         exit when Counter > 5; -- Each task prints 5 messages
      end loop;
   end Printer_Task;
   
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;
   
begin
   Put_Line("Starting parallel tasks...");
   
   -- Main task waits for other tasks to complete
   delay 20.0; -- Wait for all tasks to finish
   
   Put_Line("All tasks completed.");
end yxqppsocle;