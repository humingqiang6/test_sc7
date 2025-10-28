// Структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

// Пример создания экземпляра структуры
fn main() {
    let user = User {
        name: String::from("Анна"),
        age: 25,
    };
    
    println!("Структура User определена:");
    println!("Имя: {}", user.name);
    println!("Возраст: {}", user.age);
}