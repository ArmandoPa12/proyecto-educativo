import os

BASE_DIR = os.path.abspath(os.path.dirname(__file__))

class Config:
    SECRET_KEY = 'clave-secreta-universitaria-cambiar-en-prod'
    DATABASE = os.path.join(BASE_DIR, 'centro_educativo.db')