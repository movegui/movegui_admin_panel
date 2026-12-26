class ProgressionDataModelRevenue {
  final num todayRevenue;
  final num yesterdayRevenue;
  final num beforeRevenue;
  final num weekRevenue;
  final num montRevenue;
  final num yearRevenue;

  ProgressionDataModelRevenue({
    required this.todayRevenue,
    required this.yesterdayRevenue,
    required this.beforeRevenue,
    required this.weekRevenue,
    required this.montRevenue,
    required this.yearRevenue,
  });

  factory ProgressionDataModelRevenue.empty() => ProgressionDataModelRevenue(
    todayRevenue: 0,
    yesterdayRevenue: 0,
    beforeRevenue: 0,
    weekRevenue: 0,
    montRevenue: 0,
    yearRevenue: 0,
  );
}
