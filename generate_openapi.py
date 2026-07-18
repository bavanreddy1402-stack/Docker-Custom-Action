import json
from main import app

with open("openapi.json","w") as f:
    json.dumps(app.openapi(),f)

print("openapi.json successfully generated")
