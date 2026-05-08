import requests

BASE_URL = "http://127.0.0.1:5000"


# Endpoint 1 - Get all classes
response = requests.get(f"{BASE_URL}/classes")

print("All classes:")
print(response.json())


# Endpoint 2 - Get one class
response = requests.get(f"{BASE_URL}/classes/1")

print("Single class:")
print(response.json())


# Endpoint 3 - Add a class
new_class = {
    "class_name": "Zumba",
    "instructor_name": "Aisha",
    "class_time": "Sunday 3PM",
    "spaces_available": 7
}

response = requests.post(
    f"{BASE_URL}/add-class",
    json=new_class
)

print(response.json())