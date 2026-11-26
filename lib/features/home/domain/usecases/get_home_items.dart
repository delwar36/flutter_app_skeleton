import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/usecase.dart';
import '../entities/home_item.dart';
import '../repositories/home_repository.dart';

@lazySingleton
class GetHomeItemsUseCase implements UseCase<List<HomeItem>, NoParams> {
  final HomeRepository repository;

  GetHomeItemsUseCase(this.repository);

  @override
  Future<Either<Failure, List<HomeItem>>> call(NoParams params) async {
    return await repository.getHomeItems();
  }
}
