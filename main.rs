use std::fs::File;
use std::io::Write;
use rand::Rng;

fn main() {
    // Crear un vector y añadir elementos
    let mut vector = Vec::new();
    vector.push(10);
    vector.push(20);
    vector.push(30);
    vector.push(40);
    vector.push(50);

    // Mostrar los elementos del vector
    println!("Elementos del vector:");
    for (i, elemento) in vector.iter().enumerate() {
        println!("Índice {}: {}", i, elemento);
    }

    // Generar un nombre de archivo aleatorio
    let mut rng = rand::thread_rng();
    let nombre_archivo = format!("vector_{}.txt", rng.gen::<u32>());
    println!("Guardando en el archivo: {}", nombre_archivo);

    // Guardar el vector en el archivo
    let mut archivo = File::create(&nombre_archivo).expect("No se pudo crear el archivo");
    for (i, elemento) in vector.iter().enumerate() {
        writeln!(archivo, "Índice {}: {}", i, elemento)
            .expect("No se pudo escribir en el archivo");
    }

    println!("Vector guardado exitosamente en {}", nombre_archivo);
}