"""
Simple To-Do List REST API with Observability
Author: DevOps Project
Description: A lightweight API for managing tasks with metrics, logging, and tracing
"""

from flask import Flask, request, jsonify
from prometheus_flask_exporter import PrometheusMetrics
import logging
import json
import time
from datetime import datetime
import uuid

# Configure structured logging
logging.basicConfig(
    level=logging.INFO,
    format='%(message)s'
)
logger = logging.getLogger(__name__)

class JSONFormatter(logging.Formatter):
    def format(self, record):
        log_obj = {
            "timestamp": datetime.utcnow().isoformat(),
            "level": record.levelname,
            "message": record.getMessage(),
            "module": record.module
        }
        return json.dumps(log_obj)

handler = logging.StreamHandler()
handler.setFormatter(JSONFormatter())
logger.handlers = [handler]

# Initialize Flask app
app = Flask(__name__)

# Initialize Prometheus metrics
metrics = PrometheusMetrics(app)
metrics.info('app_info', 'Application info', version='1.0.0')

# In-memory database (simple list)
tasks = []

# Middleware for request tracing
@app.before_request
def before_request():
    request.start_time = time.time()
    request.trace_id = str(uuid.uuid4())
    logger.info({
        "event": "request_started",
        "trace_id": request.trace_id,
        "method": request.method,
        "path": request.path,
        "remote_addr": request.remote_addr
    })

@app.after_request
def after_request(response):
    duration = time.time() - request.start_time
    logger.info({
        "event": "request_completed",
        "trace_id": getattr(request, 'trace_id', 'unknown'),
        "method": request.method,
        "path": request.path,
        "status_code": response.status_code,
        "duration_ms": round(duration * 1000, 2)
    })
    response.headers['X-Trace-ID'] = getattr(request, 'trace_id', 'unknown')
    return response

# API Endpoints
@app.route('/health', methods=['GET'])
def health_check():
    """Health check endpoint"""
    return jsonify({
        "status": "healthy",
        "timestamp": datetime.utcnow().isoformat(),
        "service": "todo-api"
    }), 200

@app.route('/api/tasks', methods=['GET'])
def get_tasks():
    """Get all tasks"""
    return jsonify({
        "tasks": tasks,
        "count": len(tasks)
    }), 200

@app.route('/api/tasks', methods=['POST'])
def create_task():
    """Create a new task"""
    data = request.get_json()
    
    if not data or 'title' not in data:
        logger.warning({"event": "invalid_request", "reason": "missing_title"})
        return jsonify({"error": "Title is required"}), 400
    
    task = {
        "id": str(uuid.uuid4()),
        "title": data['title'],
        "description": data.get('description', ''),
        "completed": False,
        "created_at": datetime.utcnow().isoformat()
    }
    
    tasks.append(task)
    logger.info({"event": "task_created", "task_id": task['id']})
    
    return jsonify(task), 201

@app.route('/api/tasks/<task_id>', methods=['GET'])
def get_task(task_id):
    """Get a specific task"""
    task = next((t for t in tasks if t['id'] == task_id), None)
    
    if not task:
        return jsonify({"error": "Task not found"}), 404
    
    return jsonify(task), 200

@app.route('/api/tasks/<task_id>', methods=['PUT'])
def update_task(task_id):
    """Update a task"""
    task = next((t for t in tasks if t['id'] == task_id), None)
    
    if not task:
        return jsonify({"error": "Task not found"}), 404
    
    data = request.get_json()
    task['title'] = data.get('title', task['title'])
    task['description'] = data.get('description', task['description'])
    task['completed'] = data.get('completed', task['completed'])
    
    logger.info({"event": "task_updated", "task_id": task_id})
    return jsonify(task), 200

@app.route('/api/tasks/<task_id>', methods=['DELETE'])
def delete_task(task_id):
    """Delete a task"""
    global tasks
    task = next((t for t in tasks if t['id'] == task_id), None)
    
    if not task:
        return jsonify({"error": "Task not found"}), 404
    
    tasks = [t for t in tasks if t['id'] != task_id]
    logger.info({"event": "task_deleted", "task_id": task_id})
    
    return jsonify({"message": "Task deleted"}), 200

if __name__ == '__main__':
    logger.info({"event": "app_started", "port": 5000})
    # nosec B104: Binding to 0.0.0.0 is required for Docker container accessibility
    app.run(host='0.0.0.0', port=5000, debug=False)  # nosec
