# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(datos) {
  # Verificar que la entrada no esté vacía
  if (length(datos) == 0) {
    stop("El vector de datos está vacío")
  }
  
  # Calcular la media
  media <- mean(datos)
  
  # Calcular la varianza
  varianza <- sum((datos - media)^2) / (length(datos) - 1)
  
  # Calcular la desviación estándar (raíz cuadrada de la varianza)
  desviacion_estandar <- sqrt(varianza)
  
  return(desviacion_estandar)
}

# Ejemplo de uso
# datos_ejemplo <- c(1, 2, 3, 4, 5)
# resultado <- calcular_desviacion_estandar(datos_ejemplo)
# print(paste("La desviación estándar es:", resultado))