from flask import Blueprint, render_template, request, redirect, url_for, flash
from app.database.db import get_db

contact_bp = Blueprint('contact', __name__)

@contact_bp.route('/contacto', methods=['GET', 'POST'])
def contacto():
    if request.method == 'POST':
        nombre = request.form.get('nombre')
        email = request.form.get('email')
        telefono = request.form.get('telefono')
        mensaje = request.form.get('mensaje')

        if not nombre or not email or not mensaje:
            flash('Por favor completa los campos obligatorios.', 'danger')
        else:
            db = get_db()
            db.execute(
                'INSERT INTO contactos (nombre, email, telefono, mensaje) VALUES (?, ?, ?, ?)',
                (nombre, email, telefono, mensaje)
            )
            db.commit()
            flash('¡Mensaje enviado y registrado correctamente!', 'success')
            return redirect(url_for('contact.contacto'))

    return render_template('contacto.html', title='Contacto')