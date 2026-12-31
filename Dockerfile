# --- Etapa 1: Construcción (Builder) ---
FROM python:3.12-slim AS builder

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --user -r requirements.txt

# --- Etapa 2: Imagen final (Runtime) ---
FROM python:3.12-slim

# Creamos un usuario no-root por seguridad
RUN useradd -m appuser
WORKDIR /app

# Copiamos solo las librerías instaladas desde la etapa builder
COPY --from=builder /root/.local /home/appuser/.local
COPY app.py .

# Aseguramos permisos y agregamos el path de las librerías
RUN chown -R appuser:appuser /app /home/appuser/.local
ENV PATH=/home/appuser/.local/bin:$PATH

USER appuser
EXPOSE 5000

# Ejecutamos con Gunicorn en lugar del servidor de desarrollo
CMD ["gunicorn", "-b", "0.0.0.0:5000", "app:app"]
