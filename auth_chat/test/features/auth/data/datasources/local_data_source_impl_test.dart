import 'package:auth_chat/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../../../helper/mock/test.mocks.dart';

void main() {
  late AuthLocalDataSourceImpl dataSource;
  late MockSharedPreferences mockSharedPreferences;

  setUp(() {
    mockSharedPreferences = MockSharedPreferences();
    dataSource = AuthLocalDataSourceImpl(mockSharedPreferences);
  });


  group('cacheToken', () {
    const tToken = 'sample_token';

    test(
      'should call SharedPreferences to cache the token',
      () async {
        // Arrange
        when(mockSharedPreferences.setString(any, any)).thenAnswer((_) async => true);
        // Act
        await dataSource.cacheToken(tToken);
        // Assert
        verify(mockSharedPreferences.setString('CACHED_AUTH_TOKEN', tToken));
      },
    );
  });

  group('clearToken', () {
    test(
      'should call SharedPreferences to remove the token from cache',
      () async {
        // Arrange
        when(mockSharedPreferences.remove(any)).thenAnswer((_) async => true);
        // Act
        await dataSource.clearToken();
        // Assert
        verify(mockSharedPreferences.remove(any));
      },
    );
  });
}