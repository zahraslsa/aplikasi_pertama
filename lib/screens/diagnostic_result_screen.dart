import 'package:flutter/material.dart';

import '../data/assessment_questions.dart';
import 'diagnostic_question_screen.dart';
import 'material_detail_screen.dart';
import '../theme/app_colors.dart';
import 'material_screen.dart';
import '../widgets/codify_button.dart';

class DiagnosticResultScreen extends StatelessWidget {
  final Map<String, int> topicScores;
  final int overallScore;
  final AssessmentMode assessmentMode;
  final int? preTestScore;

  const DiagnosticResultScreen({
    super.key,
    required this.topicScores,
    required this.overallScore,
    this.assessmentMode = AssessmentMode.diagnostic,
    this.preTestScore,
  });

  String get recommendation {
    if (assessmentMode == AssessmentMode.postTest) {
      if (overallScore == 100) {
        return 'Nilai post-test mencapai 100. Lanjutkan dengan tantangan penerapan untuk menguji penggunaan konsep dalam kasus nyata.';
      }
      if (preTestScore != null) {
        final difference = overallScore - preTestScore!;
        final comparison = difference > 0
            ? 'Nilai naik $difference poin dari pre-test.'
            : difference < 0
            ? 'Nilai turun ${difference.abs()} poin dari pre-test.'
            : 'Nilai sama dengan pre-test.';
        return '$comparison Tinjau kembali kompetensi dengan nilai terendah sebelum mengulang evaluasi.';
      }
      return 'Tinjau kembali kompetensi dengan nilai terendah sebelum mengulang evaluasi.';
    }
    if (assessmentMode == AssessmentMode.applicationChallenge) {
      return overallScore >= 80
          ? 'Kamu sudah menerapkan konsep dasar pada beberapa skenario. Coba studi kasus yang lebih luas untuk latihan berikutnya.'
          : 'Periksa kembali langkah penyelesaian pada skenario yang belum tepat, lalu pelajari kompetensi terkait.';
    }

    final belowTarget =
        topicScores.entries.where((entry) => entry.value < 80).toList()
          ..sort((a, b) => a.value.compareTo(b.value));

    if (belowTarget.isEmpty) {
      return 'Semua kompetensi sudah mencapai target. Kamu bisa melanjutkan ke materi pengayaan.';
    }

    return 'Prioritaskan belajar pada materi ${belowTarget.first.key}. '
        'Materi ini memiliki nilai paling rendah dan perlu diperkuat.';
  }

  String? get recommendedTopic {
    final belowTarget =
        topicScores.entries.where((entry) => entry.value < 80).toList()
          ..sort((a, b) => a.value.compareTo(b.value));
    return belowTarget.isEmpty ? null : belowTarget.first.key;
  }

  Color getScoreColor(int score) {
    if (score >= 80) {
      return AppColors.success;
    } else if (score >= 60) {
      return AppColors.warning;
    } else {
      return AppColors.error;
    }
  }

  String getScoreLabel(int score) {
    if (score >= 80) {
      return 'Tercapai';
    } else if (score >= 60) {
      return 'Cukup';
    } else {
      return 'Perlu belajar';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hasil ${assessmentMode.title}'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOverallResult(),
            if (assessmentMode == AssessmentMode.postTest) ...[
              SizedBox(height: 14),
              _buildPreTestComparison(),
            ],
            SizedBox(height: 24),

            Text(
              'Hasil per Kompetensi',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Berikut hasil kemampuanmu pada setiap kompetensi.',
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),

            ...topicScores.entries.map(
              (entry) => _buildTopicCard(entry.key, entry.value),
            ),

            const SizedBox(height: 24),

            _buildRecommendation(),

            const SizedBox(height: 28),

            if (assessmentMode == AssessmentMode.postTest &&
                overallScore == 100)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  key: ValueKey('start-application-challenge'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DiagnosticQuestionScreen(
                          assessmentMode: AssessmentMode.applicationChallenge,
                        ),
                      ),
                    );
                  },
                  icon: Icon(Icons.code_rounded),
                  label: Text('Coba Tantangan Penerapan'),
                ),
              )
            else if (assessmentMode != AssessmentMode.applicationChallenge)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    final material = recommendedTopic == null
                        ? MaterialScreen.materialForNumber('06')
                        : MaterialScreen.materialForTopic(recommendedTopic!);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MaterialDetailScreen(
                          material: material,
                          materials: MaterialScreen.allMaterials,
                        ),
                      ),
                    );
                  },
                  icon: Icon(Icons.menu_book_rounded),
                  label: Text(
                    recommendedTopic == null
                        ? 'Mulai Materi Pengayaan'
                        : 'Pelajari $recommendedTopic',
                  ),
                ),
              ),
            const SizedBox(height: 12),
            CodifyButton(
              text: 'Kembali ke Beranda',
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverallResult() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.forestGreen,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Icon(
            Icons.emoji_events_rounded,
            color: AppColors.softWhite,
            size: 54,
          ),
          SizedBox(height: 14),
          Text(
            assessmentMode.completedTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.softWhite,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Nilai keseluruhan kamu',
            style: TextStyle(color: Color(0xB3FFFDF7), fontSize: 13),
          ),
          SizedBox(height: 6),
          Text(
            '$overallScore',
            style: TextStyle(
              color: AppColors.softWhite,
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'dari 100',
            style: TextStyle(color: Color(0xB3FFFDF7), fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildPreTestComparison() {
    final comparisonText = preTestScore == null
        ? 'Hasil pre-test belum tersedia untuk dibandingkan.'
        : 'Pre-test $preTestScore  →  Post-test $overallScore  '
              '(${overallScore - preTestScore! >= 0 ? '+' : ''}${overallScore - preTestScore!} poin)';

    return Container(
      key: ValueKey('post-test-comparison'),
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.softTint(AppColors.butterYellow, opacity: 0.22),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.butterYellow.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Perbandingan dengan pre-test',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6),
          Text(
            comparisonText,
            style: TextStyle(color: AppColors.textSecondary, height: 1.45),
          ),
        ],
      ),
    );
  }

  Widget _buildTopicCard(String topic, int score) {
    final scoreColor = getScoreColor(score);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: scoreColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              score >= 80
                  ? Icons.check_circle_outline_rounded
                  : Icons.menu_book_rounded,
              color: scoreColor,
            ),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  topic,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  getScoreLabel(score),
                  style: TextStyle(
                    fontSize: 12,
                    color: scoreColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '$score',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: scoreColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendation() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.lightbulb_outline_rounded,
            color: AppColors.primary,
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  assessmentMode == AssessmentMode.diagnostic
                      ? 'Rekomendasi Belajar'
                      : 'Tindak Lanjut',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  recommendation,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
