# Gym Booking API

## Assignment Overview

This is a Flask API connected to a MySQL database for CFG Assignment 4. 

The API allows users to:

- View all gym classes
- View one gym class
- Add a new gym class

---

## Technologies Used

- Python
- Flask
- MySQL
- DBeaver
- Requests

---

## Installation

Clone the repository and create a virtual environment. Please see below:

```bash
python3 -m venv venv
```

Activate the virtual environment:

```bash
source venv/bin/activate
```

Install dependencies:

```bash
pip install -r requirements.txt
```

---

## Database Setup

1. Open DBeaver
2. Run the `gym_booking.sql` SQL script
3. This creates:
   - the database
   - the classes table
   - sample data

---

## Config Setup

Create a `config.py` file using `config_example.py` as a guide.

Example:

```python
user = "root"
password = "your_password"
host = "localhost"
database = "gym_booking_db"
```

---

## Running the Flask API

Run:

```bash
python3 app.py
```

---

## Testing Endpoints In Browser

All classes:

```text
http://127.0.0.1:5000/classes
```

Single class:

```text
http://127.0.0.1:5000/classes/1
```

---

## Running The Client File

Open a second terminal and run:

```bash
python3 client.py
```

---

## Running main.py

Run:

```bash
python3 main.py
```