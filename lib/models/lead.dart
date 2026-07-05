class Lead {
  const Lead({
    required this.id,
    required this.name,
    required this.phone,
    required this.budget,
    required this.status,
    required this.favoritePropertyIds,
    required this.preferences,
    required this.history,
    required this.nextAction,
  });

  final String id;
  final String name;
  final String phone;
  final int budget;
  final String status;
  final List<String> favoritePropertyIds;
  final String preferences;
  final List<String> history;
  final String nextAction;
}
