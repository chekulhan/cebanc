# !pip install pyyaml


import yaml

# Read configuration file
# Se recomienda utilizar yaml.safe_load() porque permite leer datos YAML sin permitir que el archivo YAML ejecute código Python arbitrario ni cree objetos Python arbitrarios.

with open("config.yaml", "r") as file:
    config = yaml.safe_load(file)

# Access web server configuration
print(config["web_server"]["host"])
print(config["web_server"]["port"])
print(config["web_server"]["debug"])

# Access database configuration
print(config["database"]["host"])
print(config["database"]["name"])

# Access an array
print(config["database"]["tables"])

# Loop through the array
for table in config["database"]["tables"]:
    print(table)