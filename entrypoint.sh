#!/bin/sh

echo "⏳ Aguardando banco de dados..."

while ! nc -z $DB_HOST $DB_PORT; do
  sleep 1
done

echo "✅ Banco disponível!"

echo "📦 Aplicando migrations..."
python manage.py migrate --noinput

echo "📁 Coletando arquivos estáticos..."
python manage.py collectstatic --noinput

echo "👤 Criando superuser automático..."

python manage.py shell << END
from django.contrib.auth import get_user_model
User = get_user_model()

username = "${DJANGO_SUPERUSER_USERNAME}"
email = "${DJANGO_SUPERUSER_EMAIL}"
password = "${DJANGO_SUPERUSER_PASSWORD}"

if not User.objects.filter(username=username).exists():
    print("Criando superuser...")
    User.objects.create_superuser(username, email, password)
else:
    print("Superuser já existe.")
END

echo "🚀 Iniciando servidor Django..."

exec "$@"