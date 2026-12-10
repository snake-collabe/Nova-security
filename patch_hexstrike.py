"""
Script utilitaire pour ajouter automatiquement les en-tetes CORS a hexstrike_server.py
afin que le site GitHub Pages puisse appeler http://127.0.0.1:8888 directement.
Utilisation : python patch_hexstrike.py
"""
from pathlib import Path

CORS_SNIPPET = """
@app.after_request
def add_cors_headers(response):
    response.headers["Access-Control-Allow-Origin"] = "*"
    response.headers["Access-Control-Allow-Headers"] = "Content-Type, Authorization"
    response.headers["Access-Control-Allow-Methods"] = "GET, POST, OPTIONS"
    return response
"""

target = Path("hexstrike_server.py")
if not target.exists():
    print("[!] hexstrike_server.py introuvable dans ce dossier.")
else:
    content = target.read_text(encoding="utf-8")
    if "add_cors_headers" in content:
        print("[OK] Le support CORS est deja present dans hexstrike_server.py.")
    elif "app = Flask(__name__)" in content:
        content = content.replace(
            "app = Flask(__name__)",
            "app = Flask(__name__)\n" + CORS_SNIPPET,
            1
        )
        target.write_text(content, encoding="utf-8")
        print("[OK] Support CORS ajoute avec succes dans hexstrike_server.py !")
    else:
        print("[!] Ligne 'app = Flask(__name__)' non trouvee. Ajoute manuellement le bloc CORS apres la creation de app.")
