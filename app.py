from flask import Flask, jsonify, request
import os

app = Flask(__name__)

# Simularemos una base de datos en memoria por ahora (en Fase 2 será PostgreSQL)
tasks = [{"id": 1, "title": "Configurar entorno DevOps", "done": False}]

@app.route("/health", methods=["GET"])
def health():
    return jsonify({"status": "healthy", "service": "taskflow-api"}), 200

@app.route("/tasks", methods=["GET", "POST"])
def handle_tasks():
    if request.method == "POST":
        data = request.get_json()
        new_task = {
            "id": len(tasks) + 1,
            "title": data.get("title", "Sin título"),
            "done": False
        }
        tasks.append(new_task)
        return jsonify(new_task), 201
    return jsonify(tasks), 200

@app.route("/tasks/<int:task_id>", methods=["DELETE"])
def delete_task(task_id):
    global tasks
    # Busca si existe una tarea con ese ID
    task_exists = any(task["id"] == task_id for task in tasks)
    
    if not task_exists:
        return jsonify({"error": f"Tarea con id {task_id} no encontrada"}), 404
    
    # Crea una nueva lista excluyendo la tarea eliminada
    tasks = [task for task in tasks if task["id"] != task_id]
    return jsonify({"message": f"Tarea {task_id} eliminada correctamente"}), 200


if __name__ == "__main__":
    port = int(os.environ.get("PORT", 5000))
    app.run(host="0.0.0.0", port=port)
