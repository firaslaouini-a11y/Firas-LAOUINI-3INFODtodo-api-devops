"""
Unit tests for the To-Do API
"""
import pytest
import json
from app import app

@pytest.fixture
def client():
    app.config['TESTING'] = True
    with app.test_client() as client:
        yield client

def test_health_check(client):
    """Test health check endpoint"""
    response = client.get('/health')
    assert response.status_code == 200
    data = json.loads(response.data)
    assert data['status'] == 'healthy'

def test_get_tasks_empty(client):
    """Test getting tasks when list is empty"""
    response = client.get('/api/tasks')
    assert response.status_code == 200
    data = json.loads(response.data)
    assert 'tasks' in data
    assert 'count' in data

def test_create_task(client):
    """Test creating a new task"""
    response = client.post('/api/tasks', 
                          json={'title': 'Test Task', 'description': 'Test Description'})
    assert response.status_code == 201
    data = json.loads(response.data)
    assert data['title'] == 'Test Task'
    assert 'id' in data

def test_create_task_without_title(client):
    """Test creating task without title"""
    response = client.post('/api/tasks', json={})
    assert response.status_code == 400

def test_get_task(client):
    """Test getting a specific task"""
    # First create a task
    response = client.post('/api/tasks', json={'title': 'Test Task'})
    task_id = json.loads(response.data)['id']
    
    # Then get it
    response = client.get(f'/api/tasks/{task_id}')
    assert response.status_code == 200

def test_update_task(client):
    """Test updating a task"""
    # Create a task
    response = client.post('/api/tasks', json={'title': 'Original Title'})
    task_id = json.loads(response.data)['id']
    
    # Update it
    response = client.put(f'/api/tasks/{task_id}', 
                         json={'title': 'Updated Title', 'completed': True})
    assert response.status_code == 200
    data = json.loads(response.data)
    assert data['title'] == 'Updated Title'
    assert data['completed'] == True

def test_delete_task(client):
    """Test deleting a task"""
    # Create a task
    response = client.post('/api/tasks', json={'title': 'To Delete'})
    task_id = json.loads(response.data)['id']
    
    # Delete it
    response = client.delete(f'/api/tasks/{task_id}')
    assert response.status_code == 200
    
    # Verify it's gone
    response = client.get(f'/api/tasks/{task_id}')
    assert response.status_code == 404
