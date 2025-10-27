with Ada.Text_IO; use Ada.Text_IO;

procedure Parallel_Messages is

   task Printer_1;
   task Printer_2;
   task Printer_3;

   task body Printer_1 is
   begin
      for I in 1..5 loop
         Put_Line("Task 1: Message " & Integer'Image(I));
         delay 0.1;  -- 短暂延迟以允许其他任务运行
      end loop;
   end Printer_1;

   task body Printer_2 is
   begin
      for I in 1..5 loop
         Put_Line("Task 2: Message " & Integer'Image(I));
         delay 0.1;  -- 短暂延迟以允许其他任务运行
      end loop;
   end Printer_2;

   task body Printer_3 is
   begin
      for I in 1..5 loop
         Put_Line("Task 3: Message " & Integer'Image(I));
         delay 0.1;  -- 短暂延迟以允许其他任务运行
      end loop;
   end Printer_3;

begin
   Put_Line("Starting parallel tasks...");
   -- 等待所有任务完成（通过让主程序延迟足够长的时间）
   delay 2.0;
   Put_Line("All tasks completed.");
end Parallel_Messages;