from flask import Flask, jsonify

app = Flask(__name__)


@app.route('/api/data', methods=['GET'])
def get_data():
    """Returns JSON data."""
    data = {
        "status": "success",
        "message": "Hello from Flask!",
        "items": [1, 2, 3, 4, 5]
    }
    return jsonify(data)


if __name__ == '__main__':
    app.run(debug=True)
