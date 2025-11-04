# Definir la variable para el nombre del ejecutable
EXECUTABLE_NAME := my_program

# Generar un nombre aleatorio para el archivo
RANDOM_FILE := $(shell mktemp --suffix=.txt)

# Regla para guardar el nombre del ejecutable en un archivo con nombre aleatorio
save_executable_name:
	@echo $(EXECUTABLE_NAME) > $(RANDOM_FILE)
	@echo "Nombre del ejecutable guardado en: $(RANDOM_FILE)"

# Regla para limpiar (opcional)
clean:
	@rm -f $(RANDOM_FILE)
	@echo "Archivo temporal eliminado"

.PHONY: save_executable_name clean