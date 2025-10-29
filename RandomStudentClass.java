public class RandomStudentClass {
    // 私有属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public RandomStudentClass() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    public RandomStudentClass(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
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
        if (age > 0) { // 年龄必须大于0
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // GPA应该在0.0到4.0之间
            this.gpa = gpa;
        }
    }

    // 业务方法
    public boolean isHonorStudent() {
        return gpa >= 3.5;
    }

    public String getStudentStatus() {
        if (gpa >= 3.5) {
            return "优秀学生";
        } else if (gpa >= 3.0) {
            return "良好学生";
        } else if (gpa >= 2.0) {
            return "一般学生";
        } else {
            return "需要改进";
        }
    }

    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("状态: " + getStudentStatus());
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

    public static void main(String[] args) {
        // 测试RandomStudentClass类
        RandomStudentClass student1 = new RandomStudentClass("张三", 20, "2021001", "计算机科学", 3.7);
        RandomStudentClass student2 = new RandomStudentClass("李四", 19, "2021002", "数学", 2.8);

        student1.displayInfo();
        System.out.println();
        student2.displayInfo();

        System.out.println("\n张三是否为优秀学生: " + student1.isHonorStudent());
        System.out.println("李四是否为优秀学生: " + student2.isHonorStudent());
    }
}