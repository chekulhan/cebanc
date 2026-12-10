# Pydantic
**Pydantic** es una librería de Python que sirve para validar y organizar datos.

Es la herramienta favorita de los desarrolladores modernos (usada a fondo en frameworks como FastAPI o el SDK de OpenAI) por una razón principal: resuelve el problema de que Python sea un lenguaje donde las variables pueden cambiar de tipo fácilmente, lo que suele causar errores cuando recibes datos del "mundo exterior" (como un JSON de una API, un formulario web o la respuesta de un modelo de Inteligencia Artificial).

## Objetivos
Pydantic hace dos cosas principales al mismo tiempo:

- **Validación**: Comprueba que los datos que recibe tu aplicación sean exactamente lo que esperas. Si esperas un número entero y te llega un texto, te avisa inmediatamente con un error claro.

- **Conversión (Parsing)**: No solo "mira" los datos, sino que intenta corregirlos si es posible. Por ejemplo, si un campo debe ser un número entero (int) y recibe el texto "123", Pydantic lo transforma automáticamente al número 123.


*May have to pip install EmailStr specifically*

```py
from pydantic import BaseModel, EmailStr, Field

class UserProfile(BaseModel):
    id:int
    username:str
    email: EmailStr
    is_active: bool = True

incoming_json = {
    "id": "123",                      # A string, not an int!
    "username": "alice",
    "email": "not an email .com"
}

user = UserProfile(**incoming_json)
```
## Serialización

En Pydantic, la serialización es exactamente el proceso inverso a la validación:

- Validación (Entrada): Toma datos en bruto (como un texto JSON o un diccionario) y los transforma en un objeto complejo de Python.

- Serialización (Salida): Toma ese objeto de Python ya validado y lo vuelve a transformar en un formato estándar (como un diccionario normal o un texto JSON limpio) para poder guardarlo en una base de datos o enviarlo a través de una API.


Pydantic te ofrece dos métodos nativos que son increíblemente rápidos (gracias a su motor interno escrito en Rust):

1. model_dump() → Convierte a un Diccionario común
2. model_dump_json() → Convierte directo a Texto JSON  

```py
from pydantic import BaseModel

class Usuario(BaseModel):
    id: int
    nombre: str
    email: str

# dos opciones para serializar los datos
diccionario = usuario_objeto.model_dump()
print(diccionario)
print(type(diccionario)) # concertir en un diccionaro de Python

texto_json = usuario_objeto.model_dump_json()

print(texto_json) # convertir directamente a JSON String
# Output: '{"id":42,"nombre":"Carlos","email":"carlos@correo.com"}'
print(type(texto_json))
```

# Avanzado

```py
class UserAccount(BaseModel):
    username: str
    email: str
    password_hash: str

account = UserAccount(username="dev_carlos", email="c@correo.com", password_hash="secret_xyz")

# Exclude the password when sending data to the frontend/API
public_data = account.model_dump(exclude={"password_hash"})
print(public_data)
```




