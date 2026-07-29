import '../entities/analytics_narrative.dart';
import '../entities/analytics_report.dart';

class BuildAnalyticsNarrative {
  const BuildAnalyticsNarrative();

  AnalyticsNarrative call(AnalyticsReport report) {
    if (!report.hasData) {
      return const AnalyticsNarrative(
        title: 'Belum Ada Analisis',
        message: 'Catat transaksi untuk mulai membangun rekomendasi keuangan.',
        tone: AnalyticsNarrativeTone.neutral,
      );
    }

    if (report.netCashflow < 0) {
      return const AnalyticsNarrative(
        title: 'Arus Kas Perlu Dijaga',
        message:
            'Pengeluaran lebih besar dari pemasukan. Prioritaskan kebutuhan utama dan evaluasi kategori terbesar.',
        tone: AnalyticsNarrativeTone.caution,
      );
    }

    final savingRatio =
        report.income == 0 ? 0.0 : report.netCashflow / report.income;
    if (savingRatio >= 0.2) {
      return const AnalyticsNarrative(
        title: 'Arus Kas Sehat',
        message:
            'Selisih positif sudah berada di atas 20% pemasukan. Pertahankan pola ini dan alokasikan sebagian ke target keuangan.',
        tone: AnalyticsNarrativeTone.positive,
      );
    }

    return const AnalyticsNarrative(
      title: 'Masih Ada Ruang Bertumbuh',
      message:
          'Arus kas sudah positif. Kurangi kategori pengeluaran terbesar untuk memperkuat porsi tabungan.',
      tone: AnalyticsNarrativeTone.neutral,
    );
  }
}
