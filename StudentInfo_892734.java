/**
 * 学生信息类
 */
public class StudentInfo_892734 {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 构造函数
    public StudentInfo_892734(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }
    
    // 默认构造函数
    public StudentInfo_892734() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }
    
    // Getter方法
    public String getName() {
        return name;
    }
    
    public int getAge() {
        return age;
    }
    
    public String getStudentId() {
        return studentId;
    }
    
    public String getMajor() {
        return major;
    }
    
    public double getGpa() {
        return gpa;
    }
    
    // Setter方法
    public void setName(String name) {
        this.name = name;
    }
    
    public void setAge(int age) {
        if (age > 0 && age < 150) { // 年龄合理性检查
            this.age = age;
        } else {
            System.out.println("Invalid age: " + age);
        }
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setMajor(String major) {
        this.major = major;
    }
    
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // GPA合理性检查
            this.gpa = gpa;
        } else {
            System.out.println("Invalid GPA: " + gpa + " (should be between 0.0 and 4.0)");
        }
    }
    
    // 其他方法
    public void displayStudentInfo() {
        System.out.println("=== Student Information ===");
        System.out.println("Name: " + name);
        System.out.println("Age: " + age);
        System.out.println("Student ID: " + studentId);
        System.out.println("Major: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("===========================");
    }
    
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }
    
    public String getStudentStatus() {
        if (gpa >= 3.5) {
            return "Excellent";
        } else if (gpa >= 3.0) {
            return "Good";
        } else if (gpa >= 2.0) {
            return "Average";
        } else {
            return "Needs Improvement";
        }
    }
    
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }
    
    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        StudentInfo_892734 student1 = new StudentInfo_892734("Alice Johnson", 20, "S001", "Computer Science", 3.8);
        StudentInfo_892734 student2 = new StudentInfo_892734("Bob Smith", 19, "S002", "Mathematics", 3.2);
        
        // 显示学生信息
        student1.displayStudentInfo();
        student2.displayStudentInfo();
        
        // 测试方法
        System.out.println(student1.getName() + " is excellent student: " + student1.isExcellentStudent());
        System.out.println(student2.getName() + " status: " + student2.getStudentStatus());
        
        // 测试toString方法
        System.out.println(student1.toString());
    }
}