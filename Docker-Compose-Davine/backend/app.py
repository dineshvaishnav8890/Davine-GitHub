
import os
import pymysql
from flask import Flask, jsonify

app = Flask(__name__)

def get_connection():
    return pymysql.connect(
        host=os.getenv("DB_HOST", "database"),
        user=os.getenv("DB_USER", "devops"),
        password=os.getenv("DB_PASSWORD"),
        database=os.getenv("DB_NAME", "devopsdb"),
        connect_timeout=5
    )

@app.route("/api/health")
def health():
    try:
        connection = get_connection()
        with connection.cursor() as cursor:
            cursor.execute("SELECT 1")
            cursor.execute("""
                CREATE TABLE IF NOT EXISTS visits (
                    id INT AUTO_INCREMENT PRIMARY KEY,
                    message VARCHAR(255)
                )
            """)
            cursor.execute(
                "INSERT INTO visits (message) VALUES (%s)",
                ("Docker Compose is working!",)
            )
            connection.commit()
            cursor.execute("SELECT COUNT(*) FROM visits")
            count = cursor.fetchone()[0]

        connection.close()

        return jsonify({
            "status": "success",
            "backend": "Flask is running",
            "database": "MySQL connected",
            "total_visits": count
        })

    except Exception as error:
        return jsonify({
            "status": "error",
            "message": str(error)
        }), 500

@app.route("/")
def home():
    return "DevOps Backend is Running!"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
