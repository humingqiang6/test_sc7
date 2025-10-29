// Rust所有权概念演示

fn main() {
    println!("=== Rust所有权概念演示 ===\n");

    // 1. 基本的所有权转移
    println!("1. 基本的所有权转移:");
    let s1 = String::from("hello");
    println!("创建字符串 s1: {}", s1);
    
    let s2 = s1;  // s1的所有权转移到s2
    // println!("s1: {}", s1);  // 这行会报错，因为s1不再有效
    println!("s2 接收了所有权: {}", s2);
    println!();

    // 2. 函数中的所有权转移
    println!("2. 函数中的所有权转移:");
    let s3 = String::from("world");
    println!("函数调用前 s3: {}", s3);
    
    takes_ownership(s3);  // s3的所有权转移到函数内
    // println!("函数调用后 s3: {}", s3);  // 这行会报错
    
    let x = 5;
    println!("函数调用前 x (整数): {}", x);
    makes_copy(x);  // x被复制（因为i32实现了Copy trait）
    println!("函数调用后 x (整数): {}", x);  // 这行可以正常运行
    println!();

    // 3. 返回值和作用域
    println!("3. 返回值和作用域:");
    let s4 = gives_ownership();  // 函数返回所有权给s4
    println!("gives_ownership() 返回的值 s4: {}", s4);
    
    let s5 = String::from("hello");
    println!("创建 s5: {}", s5);
    let s6 = takes_and_gives_back(s5);  // 转移s5的所有权，然后返回所有权给s6
    // s5在这里已经无效了
    println!("takes_and_gives_back() 返回的值 s6: {}", s6);
    println!();

    // 4. 引用和借用
    println!("4. 引用和借用:");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("字符串 '{}' 的长度是 {}，s7 仍然有效: {}", s7, len, s7);
    
    let mut s8 = String::from("hello");
    println!("修改前 s8: {}", s8);
    change(&mut s8);  // 可变引用
    println!("修改后 s8: {}", s8);
    println!();
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("接收所有权的函数内: {}", some_string);
    // some_string在这里离开作用域，调用drop函数，内存被释放
}

// 函数复制值（对于实现了Copy trait的类型）
fn makes_copy(some_integer: i32) {
    println!("复制值的函数内: {}", some_integer);
    // some_integer在这里离开作用域，但因为是Copy类型，所以不会发生任何特殊事情
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回所有权给调用者
}

// 函数接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回所有权给调用者
}

// 使用引用（借用）而不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 返回长度，不获取所有权
}

// 使用可变引用修改值
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}