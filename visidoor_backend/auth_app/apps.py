from django.apps import AppConfig
from django.middleware.csrf import get_token
from django.http import JsonResponse


class AuthAppConfig(AppConfig):
    default_auto_field = 'django.db.models.BigAutoField'
    name = 'auth_app'

def get_csrf_token(request):
    return JsonResponse({"csrfToken": get_token(request)})