abstract class AppService {
  Future<void> init();
}

class AppServiceImpl implements AppService {
  @override
  Future<void> init() async {
    // Initialize external services, analytics, push notifications, etc.
  }
}
