with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification; use Ada.Task_Identification;

procedure Parallel_Message_Tasks is

   task type Message_Task;
   
   task body Message_Task is
      Task_Id : Task_Identification.Task_Id := Current_Task;
   begin
      Put_Line("Task " & Task_Identification.Image(Task_Id) & " is printing a message in parallel!");
   end Message_Task;

   -- 创建多个任务实例
   Task_1 : Message_Task;
   Task_2 : Message_Task;
   Task_3 : Message_Task;
   Task_4 : Message_Task;
   Task_5 : Message_Task;

begin
   Put_Line("Main program started with parallel tasks.");
   delay 0.1; -- 稍作延迟以确保所有任务完成
   Put_Line("Main program finished after all tasks completed.");
end Parallel_Message_Tasks;