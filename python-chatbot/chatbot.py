
from fastapi import FastAPI

# Initialize FastAPI application
app = FastAPI(
    title="My First FastAPI Application",
    description="A basic API for learning FastAPI",
    version="1.0.0"
)

# Home API
@app.get("/")
def home():
    return {
        "message": "Welcome to FastAPI",
        "status": "Application is running"
    }

# GET API - Get employee details
@app.get("/employee")
def get_employee():
    return {
        "employee_id": 101,
        "name": "Anindya",
        "department": "QA",
        "designation": "Software Test Engineer"
    }

# GET API - Get employee by ID
@app.get("/employee/{employee_id}")
def get_employee_by_id(employee_id: int):
    return {
        "employee_id": employee_id,
        "message": "Employee details retrieved successfully"
    }

# POST API - Create employee
@app.post("/employee")
def create_employee(name: str, department: str):
    return {
        "message": "Employee created successfully",
        "name": name,
        "department": department
    }
