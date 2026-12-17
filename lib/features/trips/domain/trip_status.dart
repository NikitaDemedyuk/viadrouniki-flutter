enum TripStatus {
  completed,
  unknown;

  static TripStatus fromJson(String raw) =>
      values.firstWhere((status) => status.name == raw, orElse: () => unknown);
}
