from django.urls import path
from .views import SignupView, VerifyOTPView, LoginView
from .views import get_csrf_token
from django.views.decorators.csrf import csrf_exempt
from django.http import JsonResponse

@csrf_exempt
def my_api_view(request):
    if request.method == "POST":
        return JsonResponse({"message": "Success"})


urlpatterns = [
    path('signup/', SignupView.as_view(), name='signup'),
    path('verify-otp/', VerifyOTPView.as_view(), name='verify_otp'),
    path('login/', LoginView.as_view(), name='login'),
    path('api/get-csrf-token/', get_csrf_token, name='get-csrf-token'),
]
