use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определяем структуру пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Генерируем имя файла на основе текущего времени (для уникальности)
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Ошибка при получении времени");
    let timestamp = duration.as_secs();
    let random_filename = format!("user_data_{}.txt", timestamp);
    
    // Сохраняем данные в файл в простом текстовом формате
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
}