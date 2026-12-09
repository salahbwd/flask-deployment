from flask import Flask, request

app = Flask(__name__)

@app.route("/", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        user = request.form.get("username")
        return f"<h2>Connecté en tant que : {user}</h2>"
    return '''
        <h1>Page de Login (Application 2)</h1>
        <form method="post">
            Nom d'utilisateur: <input type="text" name="username">
            <input type="submit" value="Se connecter">
        </form>
    '''

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5051)
