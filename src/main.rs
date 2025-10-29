use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::Rng;

// Определяем структуру пользователя с полями имя и возраст
#[derive(Serialize, Deserialize, Debug)]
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

    // Генерируем случайное имя файла
    let mut rng = rand::thread_rng();
    let random_filename = format!("user_data_{}.json", rng.gen::<u32>());
    
    // Сохраняем структуру в файл в формате JSON
    let json_data = serde_json::to_string(&user).expect("Не удалось сериализовать структуру");
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    file.write_all(json_data.as_bytes()).expect("Не удалось записать в файл");
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
}

// Для работы с serde и rand нужно добавить зависимости в Cargo.toml
// serde = { version = "1.0", features = ["derive"] }
// serde_json = "1.0"
// rand = "0.8"