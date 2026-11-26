import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../core/extensions/context_extension.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../authentication/presentation/bloc/auth_bloc.dart';
import '../../../authentication/presentation/bloc/auth_event.dart';
import '../../../authentication/presentation/bloc/auth_state.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../widgets/home_item_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(const FetchHomeItemsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Unauthenticated) {
          context.goNamed(RouteNames.login);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Architecture Skeleton'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: 'Logout',
              onPressed: () {
                _showLogoutDialog(context);
              },
            ),
          ],
        ),
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const LoadingIndicator(message: 'Loading features...');
            } else if (state is HomeError) {
              return EmptyView(
                title: 'Error Loading Data',
                subtitle: state.message,
                icon: Icons.error_outline,
                onRetry: () {
                  context.read<HomeBloc>().add(const FetchHomeItemsEvent());
                },
              );
            } else if (state is HomeLoaded) {
              if (state.items.isEmpty) {
                return EmptyView(
                  title: 'No Items',
                  subtitle: 'No items available at the moment.',
                  onRetry: () {
                    context.read<HomeBloc>().add(const FetchHomeItemsEvent());
                  },
                );
              }
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<HomeBloc>().add(const FetchHomeItemsEvent());
                },
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  itemCount: state.items.length,
                  itemBuilder: (context, index) {
                    final item = state.items[index];
                    return HomeItemCard(
                      item: item,
                      onTap: () {
                        context.showSnackBar('Tapped: ${item.title}');
                      },
                    );
                  },
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<AuthBloc>().add(const AuthLogoutRequested());
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
