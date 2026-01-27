FROM ubuntu:20.04

WORKDIR /app

# Configurar un volumen
VOLUME ["/app/data"]

# Crear archivo con nombre aleatorio dentro del volumen
RUN mkdir -p /app/data && echo "Este es un archivo en el volumen" > /app/data/61c9310f.txt

CMD ["cat", "/app/data/61c9310f.txt"]