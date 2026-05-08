import mysql.connector
from mysql.connector import Error
import config


def connect_to_db():
    """Create database connection"""

    connection = None


    try:
        connection = mysql.connector.connect(
            host=config.host,
            user=config.user,
            password=config.password,
            database=config.database
        )

        print("Database connection successful")

    except Error as e:
        print(f"Error: {e}")

    return connection


def get_all_classes():

    connection = connect_to_db()

    cursor = connection.cursor(dictionary=True)

    query = "SELECT * FROM classes"

    cursor.execute(query)

    results = cursor.fetchall()

    cursor.close()
    connection.close()

    return results


def get_class_by_id(class_id):

    connection = connect_to_db()

    cursor = connection.cursor(dictionary=True)

    query = "SELECT * FROM classes WHERE class_id = %s"

    cursor.execute(query, (class_id,))

    result = cursor.fetchone()

    cursor.close()
    connection.close()

    return result


def add_class(class_name, instructor_name, class_time, spaces_available):

    connection = connect_to_db()

    cursor = connection.cursor()

    query = """
    INSERT INTO classes
    (class_name, instructor_name, class_time, spaces_available)
    VALUES (%s, %s, %s, %s)
    """

    values = (
        class_name,
        instructor_name,
        class_time,
        spaces_available
    )

    cursor.execute(query, values)

    connection.commit()

    cursor.close()
    connection.close()
