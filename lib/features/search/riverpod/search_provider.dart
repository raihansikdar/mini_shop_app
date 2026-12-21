import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/features/search/model/search_model.dart';
import 'package:mini_shop_app/features/search/repository/search_repository.dart';
import 'package:mini_shop_app/features/search/repository/search_repository_impl.dart';
import 'package:mini_shop_app/features/search/riverpod/search_notifier.dart';

final _searchRepositoryProvider = Provider<SearchRepository>((ref) {
  return SearchRepositoryImpl();
});

final searchProvider = StateNotifierProvider<SearchNotifier, AsyncValue<SearchModel>>((ref) {
  final repository = ref.watch(_searchRepositoryProvider);
  return SearchNotifier(repository);
});
