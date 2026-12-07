import os
from flask import Blueprint, render_template, request, redirect, url_for, flash, current_app
from werkzeug.utils import secure_filename
from app.database.db import get_db

user_bp = Blueprint('user', __name__, url_prefix='/usuarios')

@user_bp.route('/', methods=['GET', 'POST'])
def gestionar_usuarios():
    db = get_db()

    if request.method == 'POST':
        # 1. Capturar inputs estándar
        nombre_completo = request.form.get('nombre_completo')
        email = request.form.get('email')
        password_hash = request.form.get('password') # En producción usar generate_password_hash
        telefono = request.form.get('telefono')
        sitio_web = request.form.get('sitio_web')
        edad = request.form.get('edad', type=int)
        nivel_experiencia = request.form.get('nivel_experiencia', type=int)
        fecha_nacimiento = request.form.get('fecha_nacimiento')
        hora_preferida = request.form.get('hora_preferida')
        rol = request.form.get('rol')
        genero = request.form.get('genero')
        color_favorito = request.form.get('color_favorito')
        biografia = request.form.get('biografia')

        # 2. Capturar Checkboxes (si no se marcan, HTML no los envía, por eso usamos 'in request.form')
        acepta_terminos = 1 if 'acepta_terminos' in request.form else 0
        recibir_boletin = 1 if 'recibir_boletin' in request.form else 0

        # 3. Capturar Archivo (<input type="file">)
        archivo = request.files.get('avatar')
        avatar_ruta = 'default.png'
        if archivo and archivo.filename != '':
            filename = secure_filename(archivo.filename)
            ruta_guardado = os.path.join(current_app.root_path, 'static', 'img', filename)
            archivo.save(ruta_guardado)
            avatar_ruta = filename

        # 4. Insertar en SQLite con SQL puro
        try:
            db.execute('''
                INSERT INTO usuarios (
                    nombre_completo, email, password_hash, telefono, sitio_web,
                    edad, nivel_experiencia, fecha_nacimiento, hora_preferida,
                    rol, genero, acepta_terminos, recibir_boletin,
                    color_favorito, biografia, avatar_ruta
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            ''', (
                nombre_completo, email, password_hash, telefono, sitio_web,
                edad, nivel_experiencia, fecha_nacimiento, hora_preferida,
                rol, genero, acepta_terminos, recibir_boletin,
                color_favorito, biografia, avatar_ruta
            ))
            db.commit()
            flash('Usuario de prueba registrado con éxito.', 'success')
            return redirect(url_for('user.gestionar_usuarios'))
        except db.IntegrityError:
            flash('Error: Ese correo electrónico ya está registrado.', 'danger')

    # Consultar todos los usuarios para mostrarlos y consumirlos en la vista
    usuarios = db.execute('SELECT * FROM usuarios ORDER BY id DESC').fetchall()
    return render_template('usuarios.html', title='Prueba de Usuarios', usuarios=usuarios)