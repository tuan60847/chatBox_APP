import 'package:chatappmobile/core/network/auth_api_client.dart';
import 'package:chatappmobile/core/network/retrofit_client.dart';
import 'package:chatappmobile/core/storage/token_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());

final dioProvider = Provider((ref) => RetrofitClient().dio);

final authApiProvider = Provider<AuthApiClient>(
  (ref) => AuthApiClient(ref.watch(dioProvider)),
);
