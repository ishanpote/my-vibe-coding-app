from flask import Flask, render_template

app = Flask(__name__)

@app.route('/')
def index():
    """Renders the modern, responsive homepage."""
    return render_template('index.html')

import os

if __name__ == '__main__':
    # Read port from environment variable, default to 5000
    port = int(os.environ.get('PORT', 5000))
    # Bind to 0.0.0.0 to enable access from inside the container
    app.run(debug=True, host='0.0.0.0', port=port)
