import json

with open("config.json", "r") as file:
    config = json.load(file)

print(config)
print(type(config)) # ¿que tipo de dato es?

print(config["web_server"]["host"])
print(config["web_server"].get("sasa"))
print(config["database"]["port"])
print(config["database"]["tables"][0])

for table in config["database"]["tables"]:
    print(table)


# agregamos un nuevo key, value pair
config["web_server"]["timeout"] = 30

print(config)


with open("config.json", "w") as file:
    json.dump(config, file, indent=4)

# OJO: json.dump convierte un objeto en formato JSON y lo guarda en un archivo.
# Sin embargo, json.dumps con S serializa el objetivo a string

x = json.dumps(config)
print(x)
print(type(x))

# S en dumps y loads significa string.
