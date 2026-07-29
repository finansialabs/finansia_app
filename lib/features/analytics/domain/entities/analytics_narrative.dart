enum AnalyticsNarrativeTone { positive, caution, neutral }

class AnalyticsNarrative {
  const AnalyticsNarrative({
    required this.title,
    required this.message,
    required this.tone,
  });

  final String title;
  final String message;
  final AnalyticsNarrativeTone tone;
}
