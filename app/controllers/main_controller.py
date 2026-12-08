from flask import Blueprint, render_template
from app.database.db import get_db

main_bp = Blueprint('main', __name__)

@main_bp.route('/')
def index():
    return render_template('index.html', title='Inicio')

@main_bp.route('/nosotros')
def nosotros():
    return render_template('nosotros.html', title='Nosotros')

@main_bp.route('/servicios')
def servicios():
    db = get_db()
    lista_servicios = db.execute('SELECT * FROM servicios').fetchall()
    return render_template('servicios.html', title='Servicios', servicios=lista_servicios)