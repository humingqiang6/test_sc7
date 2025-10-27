with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Concurrent_Printing_Demo is

   task type Printer_Task (Task_ID : Integer; Num_Messages : Integer);

   task body Printer_Task is
      subtype Message_Range is Integer range 1..100;
      package Random_Numbers is new Ada.Numerics.Discrete_Random (Message_Range);
      Gen : Random_Numbers.Generator;
      Rand_Value : Message_Range;
   begin
      Random_Numbers.Reset(Gen);
      for I in 1..Num_Messages loop
         Rand_Value := Random_Numbers.Random(Gen);
         Put_Line("Task" & Integer'Image(Task_ID) & 
                  " - Message" & Integer'Image(I) & 
                  " - Random:" & Integer'Image(Rand_Value));
         delay 0.1;
      end loop;
   end Printer_Task;

   -- 创建多个任务实例
   T1 : Printer_Task(1, 5);
   T2 : Printer_Task(2, 5);
   T3 : Printer_Task(3, 5);

begin
   Put_Line("Concurrent printing demo started...");
   delay 2.0;
   Put_Line("Demo completed.");
end Concurrent_Printing_Demo;