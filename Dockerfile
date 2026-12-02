# 1. Imagen base: Python ligero
FROM python:3.11-slim

# 2. Carpeta de trabajo dentro del contenedor
WORKDIR /app

# 3. Copiar primero las dependencias (aprovecha la cach? de Docker)
COPY requirements.txt .

# 4. Instalar dependencias
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copiar el c?digo y las plantillas
COPY app.py .
COPY templates/ templates/

# 6. Documentar el puerto que usa la app
EXPOSE 5000

# 7. Comando que se ejecuta al iniciar el contenedor
CMD ["python", "app.py"]
