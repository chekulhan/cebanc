def decorator_antes_despues(func):

    def wrapper():
        print("Antes")
        result = func()
        print(result)
        print("Despues")
        return result
    
    return wrapper

@decorator_antes_despues
def say_hello():
    return "Hello!"


result = say_hello()


def log_wrapper(func):

    def wrapper(*args):
        print(f"User is deleting {args}")
        func(*args)

    return wrapper

@log_wrapper
def delete_account(id):
    print(f"deleting account {id}")

delete_account(4)






def validar_usuario(func):
    def wrapper(*args, **kwargs):

        print(*args)
        if len(args[0]) > 0:
            return func(*args, **kwargs)
        else:
            print(f"Error con user {args}")
    return wrapper

@validar_usuario
def registrar_usuario(nombre, edad):
    print(f"Usuario {nombre} registrado con edad {edad}")


registrar_usuario("Jon", 12)
registrar_usuario("", 9)
registrar_usuario("Maria", 20)