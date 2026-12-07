from flask import Flask
from config import Config

def create_app():
    app = Flask(__name__)
    app.config.from_object(Config)

    from app.database import db
    db.init_app(app)

    # Registrar Controladores
    from app.controllers.main_controller import main_bp
    from app.controllers.contact_controller import contact_bp
    from app.controllers.user_controller import user_bp

    app.register_blueprint(main_bp)
    app.register_blueprint(contact_bp)
    app.register_blueprint(user_bp)

    return app