import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/home_item_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<HomeItemModel>> getHomeItems();
}

@LazySingleton(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final DioClient dioClient;

  HomeRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<HomeItemModel>> getHomeItems() async {
    try {
      final response = await dioClient.get(ApiEndpoints.homeItems);
      if (response.statusCode == 200 && response.data != null) {
        final List list = response.data is List ? response.data : response.data['data'] ?? [];
        return list.map((e) => HomeItemModel.fromJson(e as Map<String, dynamic>)).toList();
      }
      throw ServerException('Failed to fetch home items', response.statusCode);
    } catch (_) {
      // Mock fallback data for instant out-of-the-box demonstration
      return const [
        HomeItemModel(
          id: '1',
          title: 'Clean Architecture',
          description: 'Separation of concerns across Domain, Data, and Presentation layers.',
        ),
        HomeItemModel(
          id: '2',
          title: 'BLoC State Management',
          description: 'Predictable state management using flutter_bloc and equatable.',
        ),
        HomeItemModel(
          id: '3',
          title: 'Dependency Injection',
          description: 'Decoupled service locator powered by GetIt.',
        ),
        HomeItemModel(
          id: '4',
          title: 'GoRouter Navigation',
          description: 'Declarative routing with named paths and transition safety.',
        ),
      ];
    }
  }
}
