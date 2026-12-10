class ProgressionDataCountModel {
  final int todayCount;
  final int yesterdayCount;
  final int beforeCount;
  final int weekCount;
  final int monthCount;
  final int yearCount;

  ProgressionDataCountModel({
    required this.todayCount,
    required this.yesterdayCount,
    required this.beforeCount,
    required this.weekCount,
    required this.monthCount,
    required this.yearCount,
  });

  factory ProgressionDataCountModel.empty() => ProgressionDataCountModel(
    todayCount: 0,
    yesterdayCount: 0,
    beforeCount: 0,
    weekCount: 0,
    monthCount: 0,
    yearCount: 0,
  );
}
