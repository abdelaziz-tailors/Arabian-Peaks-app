import 'package:arabian_peaks_app/core/data/datasource/remote/dio/dio_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:arabian_peaks_app/features/auth/domain/domain/auth_repo.dart';
import 'auth_repo_test.mocks.dart'; // Import generated mocks

@GenerateMocks([DioClient, SharedPreferences, FirebaseMessaging])
void main() {
  late AuthRepository authRepository;
  late MockDioClient mockDioClient;
  late MockSharedPreferences mockPrefs;

  setUp(() {
    mockDioClient = MockDioClient();
    mockPrefs = MockSharedPreferences();

    authRepository = AuthRepository(
      dioClient: mockDioClient,
      sharedPreferences: mockPrefs,
    );
  });

  group('AuthRepository Tests', () {
    test('saveUserToken() should save token to SharedPreferences', () async {
      when(mockPrefs.setString(any, any)).thenAnswer((_) async => true);

      await authRepository.saveUserToken('token123');

      verify(mockPrefs.setString('userLoginToken', 'token123')).called(1);
    });

    test('getUserToken() should return saved token', () async {
      when(mockPrefs.getString('userLoginToken')).thenReturn('token123');

      final token = authRepository.getUserToken();

      expect(token, 'token123');
    });

    test('getData() should return successful ApiResponse', () async {
      final response = Response(
        requestOptions: RequestOptions(path: 'supervisor/getAuthCategory'),
        data: {'data': 'test data'},
        statusCode: 200,
      );
      when(
        mockDioClient.get('supervisor/getAuthCategory'),
      ).thenAnswer((_) async => response);

      final result = await authRepository.getData();

      expect(result.response?.data, {'data': 'test data'});
      expect(result.error, isNull);
    });

    test('getCountry() should return successful ApiResponse', () async {
      final response = Response(
        requestOptions: RequestOptions(path: 'country'),
        data: {'country': 'USA'},
        statusCode: 200,
      );
      when(mockDioClient.get('country')).thenAnswer((_) async => response);

      final result = await authRepository.getCountry();

      expect(result.response?.data, {'country': 'USA'});
      expect(result.error, isNull);
    });

    test('deleteAccount() should return successful ApiResponse', () async {
      final response = Response(
        requestOptions: RequestOptions(path: 'deleteAccount'),
        data: {'message': 'Account deleted'},
        statusCode: 200,
      );
      when(
        mockDioClient.get(
          'deleteAccount',
          queryParameters: anyNamed('queryParameters'),
        ),
      ).thenAnswer((_) async => response);

      final result = await authRepository.deleteAccount();

      expect(result.response?.data, {'message': 'Account deleted'});
      expect(result.error, isNull);
    });

    test('logout() should return successful ApiResponse', () async {
      final response = Response(
        requestOptions: RequestOptions(path: 'logout'),
        data: {'message': 'Logged out'},
        statusCode: 200,
      );
      when(mockDioClient.post('logout')).thenAnswer((_) async => response);

      final result = await authRepository.logout();

      expect(result.response?.data, {'message': 'Logged out'});
      expect(result.error, isNull);
    });

    test('login() should return successful ApiResponse', () async {
      final response = Response(
        requestOptions: RequestOptions(path: 'login'),
        data: {'token': 'abc123'},
        statusCode: 200,
      );
      when(
        mockDioClient.post(
          'login',
          queryParameters: anyNamed('queryParameters'),
        ),
      ).thenAnswer((_) async => response);

      final result = await authRepository.login({
        'email': 'test@test.com',
        'password': '123456',
      });

      expect(result.response?.data['token'], 'abc123');
      expect(result.error, isNull);
    });

    test('signUp() should return successful ApiResponse', () async {
      final response = Response(
        requestOptions: RequestOptions(path: 'register'),
        data: {'message': 'User registered'},
        statusCode: 200,
      );
      when(
        mockDioClient.post(
          'register',
          queryParameters: anyNamed('queryParameters'),
        ),
      ).thenAnswer((_) async => response);

      final result = await authRepository.signUp({
        'email': 'newuser@test.com',
        'password': '123456',
      });

      expect(result.response?.data['message'], 'User registered');
      expect(result.error, isNull);
    });

    test('forgetPassword() should return successful ApiResponse', () async {
      final response = Response(
        requestOptions: RequestOptions(path: 'forgetPassword'),
        data: {'message': 'Password reset link sent'},
        statusCode: 200,
      );
      when(
        mockDioClient.post('forgetPassword', data: anyNamed('data')),
      ).thenAnswer((_) async => response);

      final result = await authRepository.forgetPassword({
        'email': 'test@test.com',
      });

      expect(result.response?.data['message'], 'Password reset link sent');
      expect(result.error, isNull);
    });

    test('updatePassword() should return successful ApiResponse', () async {
      final response = Response(
        requestOptions: RequestOptions(path: 'updatePassword'),
        data: {'message': 'Password updated'},
        statusCode: 200,
      );
      when(
        mockDioClient.post('updatePassword', data: anyNamed('data')),
      ).thenAnswer((_) async => response);

      final result = await authRepository.updatePassword({
        'password': 'newpassword',
      });

      expect(result.response?.data['message'], 'Password updated');
      expect(result.error, isNull);
    });

    test('otp() should return successful ApiResponse', () async {
      final response = Response(
        requestOptions: RequestOptions(path: 'verifyOtp'),
        data: {'message': 'OTP verified'},
        statusCode: 200,
      );
      when(
        mockDioClient.post(
          'verifyOtp',
          queryParameters: anyNamed('queryParameters'),
        ),
      ).thenAnswer((_) async => response);

      final result = await authRepository.otp({'otp': '123456'});

      expect(result.response?.data['message'], 'OTP verified');
      expect(result.error, isNull);
    });

    test('verifyEmail() should return successful ApiResponse', () async {
      final response = Response(
        requestOptions: RequestOptions(path: 'verifyEmail'),
        data: {'message': 'Email verified'},
        statusCode: 200,
      );
      when(
        mockDioClient.post(
          'verifyEmail',
          queryParameters: anyNamed('queryParameters'),
        ),
      ).thenAnswer((_) async => response);

      final result = await authRepository.verifyEmail({
        'email': 'test@test.com',
      });

      expect(result.response?.data['message'], 'Email verified');
      expect(result.error, isNull);
    });

    test('updateToken() should return successful ApiResponse', () async {
      final response = Response(
        requestOptions: RequestOptions(path: 'tokenUri'),
        data: {'message': 'Token updated'},
        statusCode: 200,
      );
      when(
        mockDioClient.post('tokenUri', data: anyNamed('data')),
      ).thenAnswer((_) async => response);

      final result = await authRepository.updateToken();

      expect(result.response?.data['message'], 'Token updated');
      expect(result.error, isNull);
    });
  });
}
