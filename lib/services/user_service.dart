class UserService {
  Future<String> getDisplayName() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return 'Alex'; // placeholder
  }
}

