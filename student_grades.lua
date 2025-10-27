-- 学生成绩表
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分
local total_score = 0
local student_count = #student_grades

for i, student in ipairs(student_grades) do
    total_score = total_score + student.score
end

local average_score = total_score / student_count

-- 输出结果
print("学生成绩表:")
for i, student in ipairs(student_grades) do
    print("姓名: " .. student.name .. ", 成绩: " .. student.score)
end

print("\n总分: " .. total_score)
print("学生人数: " .. student_count)
print("平均分: " .. string.format("%.2f", average_score))

-- 将数据保存到文件
local file = io.open("student_data.lua", "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local student_grades = {\n")
    for i, student in ipairs(student_grades) do
        file:write("    {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    file:write("}\n")
    file:write("local average_score = " .. string.format("%.2f", average_score) .. "\n")
    file:write("return {grades = student_grades, average = average_score}\n")
    file:close()
    print("\n数据已保存到 student_data.lua 文件中")
else
    print("无法创建文件")
end