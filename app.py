from flask import Flask, jsonify, request
import db_utils

app = Flask(__name__)


@app.route('/')
def home():
    return "Welcome to the Gym Booking API"


# Endpoint 1
@app.route('/classes', methods=['GET'])
def get_classes():

    classes = db_utils.get_all_classes()

    return jsonify(classes)


# Endpoint 2
@app.route('/classes/<int:class_id>', methods=['GET'])
def get_single_class(class_id):

    gym_class = db_utils.get_class_by_id(class_id)

    return jsonify(gym_class)


# Endpoint 3
@app.route('/add-class', methods=['POST'])
def create_class():

    new_class = request.json

    db_utils.add_class(
        new_class['class_name'],
        new_class['instructor_name'],
        new_class['class_time'],
        new_class['spaces_available']
    )

    return jsonify({"message": "Class added successfully"})


if __name__ == '__main__':
    app.run(debug=True)