from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework import status
from rest_framework_simplejwt.tokens import RefreshToken
from django.contrib.auth import authenticate, get_user_model
from django.shortcuts import get_object_or_404
from .models import OTP
from .serializers import UserSerializer
from django.http import HttpResponse, JsonResponse
from django.middleware.csrf import get_token
from django.views.decorators.csrf import ensure_csrf_cookie
from rest_framework.decorators import api_view, permission_classes
from rest_framework.permissions import AllowAny
import random

User = get_user_model()

# Generate JWT Token
def get_tokens_for_user(user):
    refresh = RefreshToken.for_user(user)
    return {
        'refresh': str(refresh),
        'access': str(refresh.access_token),
    }

class SignupView(APIView):
    def post(self, request):
        # Get CSRF Token
        csrf_token = get_token(request)

        # Validate User Data
        serializer = UserSerializer(data=request.data)
        if serializer.is_valid():
            phone_number = serializer.validated_data.get("phone_number")

            # Check if user already exists
            if User.objects.filter(username=phone_number).exists():
                return Response({"error": "User with this phone number already exists."}, status=status.HTTP_400_BAD_REQUEST)

            # Save user
            user = serializer.save()

            # Generate and store OTP
            otp = str(random.randint(100000, 999999))
            OTP.objects.create(phone_number=user.phone_number, otp=otp)

            # Simulate OTP sending (Replace with actual SMS API)
            print(f"OTP for {user.phone_number}: {otp}")

            return Response(
                {"message": "User registered successfully. OTP sent.", "csrf_token": csrf_token},
                status=status.HTTP_201_CREATED
            )


class VerifyOTPView(APIView):
    def post(self, request):
        phone_number = request.data.get('phone_number')
        otp_entered = request.data.get('otp')

        try:
            otp_record = OTP.objects.get(phone_number=phone_number)
            if otp_record.otp == otp_entered:
                user = get_object_or_404(User, phone_number=phone_number)
                user.is_verified = True  # Assuming you have this field
                user.save()
                token = get_tokens_for_user(user)
                return Response({'message': 'OTP verified successfully', 'token': token}, status=status.HTTP_200_OK)
            return Response({'error': 'Invalid OTP'}, status=status.HTTP_400_BAD_REQUEST)
        except OTP.DoesNotExist:
            return Response({'error': 'OTP not found'}, status=status.HTTP_400_BAD_REQUEST)

class LoginView(APIView):
    def post(self, request):
        phone_number = request.data.get('phone_number')
        password = request.data.get('password')

        user = get_object_or_404(User, phone_number=phone_number)

        if user.check_password(password):
            token = get_tokens_for_user(user)
            return Response({'message': 'Login successful', 'token': token}, status=status.HTTP_200_OK)
        return Response({'error': 'Invalid credentials'}, status=status.HTTP_400_BAD_REQUEST)

def home(request):
    return HttpResponse("Welcome to Visidoor Backend!")

@ensure_csrf_cookie
def get_csrf_token(request):
    return JsonResponse({'csrfToken': get_token(request)})
