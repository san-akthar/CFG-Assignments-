import requests

BASE_URL = "http://127.0.0.1:5000"


def run():

    print("Welcome to the Gym Booking System")
    print("Displaying available classes...")

    response = requests.get(f"{BASE_URL}/classes")

    classes = response.json()

    for gym_class in classes:

        print(
            f"{gym_class['class_name']} - "
            f"Instructor: {gym_class['instructor_name']}"
        )


run()