with Ada.Text_IO; use Ada.Text_IO;

procedure Task_Communication is

   task type Message_Task (ID : Integer);

   task body Message_Task is
   begin
      for I in 1..3 loop
         Put_Line("Message_Task" & Integer'Image(ID) & " - Message " & Integer'Image(I));
         delay 0.2;
      end loop;
   end Message_Task;

   T1 : Message_Task (1);
   T2 : Message_Task (2);
   T3 : Message_Task (3);

begin
   Put_Line("Main procedure waiting for tasks to complete...");
   delay 2.0;
   Put_Line("All tasks finished.");
end Task_Communication;