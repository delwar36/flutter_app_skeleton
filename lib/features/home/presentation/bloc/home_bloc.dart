import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/utils/usecase.dart';
import '../../domain/usecases/get_home_items.dart';
import 'home_event.dart';
import 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetHomeItemsUseCase getHomeItemsUseCase;

  HomeBloc({required this.getHomeItemsUseCase}) : super(const HomeInitial()) {
    on<FetchHomeItemsEvent>(_onFetchHomeItems);
  }

  Future<void> _onFetchHomeItems(
    FetchHomeItemsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    final result = await getHomeItemsUseCase(const NoParams());
    result.fold(
      (failure) => emit(HomeError(failure.message)),
      (items) => emit(HomeLoaded(items)),
    );
  }
}
