import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex/core/client/client_app.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late ClientAppImpl clientApp;
  late MockDio mockDio;

  setUp(() {
    mockDio = MockDio();
    clientApp = ClientAppImpl(dio: mockDio);
  });

  group('ClientAppImpl', () {
    group('get', () {
      test('deve retornar Response quando get é chamado com sucesso', () async {
        // Arrange
        const url = 'https://example.com/api/test';
        final expectedResponse = Response(
          requestOptions: RequestOptions(path: url),
          data: {'message': 'success'},
          statusCode: 200,
        );

        when(() => mockDio.get<dynamic>(
              url,
              queryParameters: any<Map<String, dynamic>?>(named: 'queryParameters'),
            )).thenAnswer((_) async => expectedResponse);

        // Act
        final result = await clientApp.get(url);

        // Assert
        expect(result, equals(expectedResponse));
        expect(result.statusCode, equals(200));
        verify(() => mockDio.get<dynamic>(url, queryParameters: null)).called(1);
      });

      test('deve passar queryParameters quando fornecidos', () async {
        // Arrange
        const url = 'https://example.com/api/test';
        final queryParams = {'page': '1', 'limit': '10'};
        final expectedResponse = Response(
          requestOptions: RequestOptions(path: url),
          data: {'message': 'success'},
          statusCode: 200,
        );

        when(() => mockDio.get<dynamic>(
              url,
              queryParameters: any<Map<String, dynamic>?>(named: 'queryParameters'),
            )).thenAnswer((_) async => expectedResponse);

        // Act
        await clientApp.get(url, queryParameters: queryParams);

        // Assert
        verify(() => mockDio.get<dynamic>(url, queryParameters: queryParams))
            .called(1);
      });

      test('deve propagar DioException quando get falha', () async {
        // Arrange
        const url = 'https://example.com/api/test';
        final exception = DioException(
          requestOptions: RequestOptions(path: url),
          type: DioExceptionType.connectionTimeout,
        );

        when(() => mockDio.get<dynamic>(
              url,
              queryParameters: any<Map<String, dynamic>?>(named: 'queryParameters'),
            )).thenThrow(exception);

        // Act & Assert
        expect(
          () => clientApp.get(url),
          throwsA(isA<DioException>()),
        );
        verify(() => mockDio.get<dynamic>(url, queryParameters: null)).called(1);
      });
    });

    group('post', () {
      test('deve retornar Response quando post é chamado com sucesso', () async {
        // Arrange
        const url = 'https://example.com/api/test';
        final body = {'name': 'Test', 'value': 123};
        final expectedResponse = Response(
          requestOptions: RequestOptions(path: url),
          data: {'id': 1, 'name': 'Test'},
          statusCode: 201,
        );

        when(() => mockDio.post<dynamic>(
              url,
              data: any<Map<String, dynamic>?>(named: 'data'),
            )).thenAnswer((_) async => expectedResponse);

        // Act
        final result = await clientApp.post(url, body: body);

        // Assert
        expect(result, equals(expectedResponse));
        expect(result.statusCode, equals(201));
        verify(() => mockDio.post<dynamic>(url, data: body)).called(1);
      });

      test('deve passar body quando fornecido', () async {
        // Arrange
        const url = 'https://example.com/api/test';
        final body = {'key': 'value'};
        final expectedResponse = Response(
          requestOptions: RequestOptions(path: url),
          data: {'success': true},
          statusCode: 200,
        );

        when(() => mockDio.post<dynamic>(
              url,
              data: any<Map<String, dynamic>?>(named: 'data'),
            )).thenAnswer((_) async => expectedResponse);

        // Act
        await clientApp.post(url, body: body);

        // Assert
        verify(() => mockDio.post<dynamic>(url, data: body)).called(1);
      });

      test('deve propagar DioException quando post falha', () async {
        // Arrange
        const url = 'https://example.com/api/test';
        final body = {'name': 'Test'};
        final exception = DioException(
          requestOptions: RequestOptions(path: url),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(path: url),
            statusCode: 400,
          ),
        );

        when(() => mockDio.post<dynamic>(
              url,
              data: any<Map<String, dynamic>?>(named: 'data'),
            )).thenThrow(exception);

        // Act & Assert
        expect(
          () => clientApp.post(url, body: body),
          throwsA(isA<DioException>()),
        );
        verify(() => mockDio.post<dynamic>(url, data: body)).called(1);
      });
    });

    group('put', () {
      test('deve retornar Response quando put é chamado com sucesso', () async {
        // Arrange
        const url = 'https://example.com/api/test/1';
        final body = {'name': 'Updated Test'};
        final expectedResponse = Response(
          requestOptions: RequestOptions(path: url),
          data: {'id': 1, 'name': 'Updated Test'},
          statusCode: 200,
        );

        when(() => mockDio.put<dynamic>(
              url,
              data: any<Map<String, dynamic>?>(named: 'data'),
            )).thenAnswer((_) async => expectedResponse);

        // Act
        final result = await clientApp.put(url, body: body);

        // Assert
        expect(result, equals(expectedResponse));
        expect(result.statusCode, equals(200));
        verify(() => mockDio.put<dynamic>(url, data: body)).called(1);
      });

      test('deve passar body quando fornecido', () async {
        // Arrange
        const url = 'https://example.com/api/test/1';
        final body = {'key': 'updated value'};
        final expectedResponse = Response(
          requestOptions: RequestOptions(path: url),
          data: {'success': true},
          statusCode: 200,
        );

        when(() => mockDio.put<dynamic>(
              url,
              data: any<Map<String, dynamic>?>(named: 'data'),
            )).thenAnswer((_) async => expectedResponse);

        // Act
        await clientApp.put(url, body: body);

        // Assert
        verify(() => mockDio.put<dynamic>(url, data: body)).called(1);
      });

      test('deve propagar DioException quando put falha', () async {
        // Arrange
        const url = 'https://example.com/api/test/1';
        final body = {'name': 'Test'};
        final exception = DioException(
          requestOptions: RequestOptions(path: url),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(path: url),
            statusCode: 404,
          ),
        );

        when(() => mockDio.put<dynamic>(
              url,
              data: any<Map<String, dynamic>?>(named: 'data'),
            )).thenThrow(exception);

        // Act & Assert
        expect(
          () => clientApp.put(url, body: body),
          throwsA(isA<DioException>()),
        );
        verify(() => mockDio.put<dynamic>(url, data: body)).called(1);
      });
    });

    group('delete', () {
      test('deve retornar Response quando delete é chamado com sucesso', () async {
        // Arrange
        const url = 'https://example.com/api/test/1';
        final expectedResponse = Response(
          requestOptions: RequestOptions(path: url),
          data: null,
          statusCode: 204,
        );

        when(() => mockDio.delete<dynamic>(
              url,
              data: any<Map<String, dynamic>?>(named: 'data'),
            )).thenAnswer((_) async => expectedResponse);

        // Act
        final result = await clientApp.delete(url);

        // Assert
        expect(result, equals(expectedResponse));
        expect(result.statusCode, equals(204));
        verify(() => mockDio.delete<dynamic>(url, data: null)).called(1);
      });

      test('deve passar body quando fornecido', () async {
        // Arrange
        const url = 'https://example.com/api/test/1';
        final body = {'reason': 'deleted by user'};
        final expectedResponse = Response(
          requestOptions: RequestOptions(path: url),
          data: {'success': true},
          statusCode: 200,
        );

        when(() => mockDio.delete<dynamic>(
              url,
              data: any<Map<String, dynamic>?>(named: 'data'),
            )).thenAnswer((_) async => expectedResponse);

        // Act
        await clientApp.delete(url, body: body);

        // Assert
        verify(() => mockDio.delete<dynamic>(url, data: body)).called(1);
      });

      test('deve propagar DioException quando delete falha', () async {
        // Arrange
        const url = 'https://example.com/api/test/1';
        final exception = DioException(
          requestOptions: RequestOptions(path: url),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(path: url),
            statusCode: 404,
          ),
        );

        when(() => mockDio.delete<dynamic>(
              url,
              data: any<Map<String, dynamic>?>(named: 'data'),
            )).thenThrow(exception);

        // Act & Assert
        expect(
          () => clientApp.delete(url),
          throwsA(isA<DioException>()),
        );
        verify(() => mockDio.delete<dynamic>(url, data: null)).called(1);
      });
    });
  });
}

