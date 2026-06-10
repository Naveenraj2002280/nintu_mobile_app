/// Domain models for Nintu. Plain immutable classes — no codegen, mock-friendly.
library;

enum ReportStatus { processing, completed, failed }

enum ReportType { excel, csv, pdf }

enum AlertSeverity { info, warning, critical }

enum RiskLevel { low, medium, high }

class UserProfile {
  final String id;
  final String name;
  final String email;
  final String company;
  final String role;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.company,
    required this.role,
  });
}

class Kpi {
  final String label;
  final String value;
  final double changePercent; // vs previous period
  final String unit;

  const Kpi({
    required this.label,
    required this.value,
    required this.changePercent,
    this.unit = '',
  });

  bool get isPositive => changePercent >= 0;
}

class TrendPoint {
  final String label; // e.g. month abbreviation
  final double value;

  const TrendPoint(this.label, this.value);
}

class BusinessReport {
  final String id;
  final String fileName;
  final ReportType type;
  final ReportStatus status;
  final DateTime uploadedAt;
  final String sizeLabel;

  const BusinessReport({
    required this.id,
    required this.fileName,
    required this.type,
    required this.status,
    required this.uploadedAt,
    required this.sizeLabel,
  });
}

class BusinessAlert {
  final String id;
  final String title;
  final String message;
  final AlertSeverity severity;
  final DateTime createdAt;
  final bool read;

  const BusinessAlert({
    required this.id,
    required this.title,
    required this.message,
    required this.severity,
    required this.createdAt,
    this.read = false,
  });

  BusinessAlert copyWith({bool? read}) => BusinessAlert(
        id: id,
        title: title,
        message: message,
        severity: severity,
        createdAt: createdAt,
        read: read ?? this.read,
      );
}

class RiskItem {
  final String title;
  final String detail;
  final RiskLevel level;

  const RiskItem({required this.title, required this.detail, required this.level});
}

class ExecutiveSummary {
  final String headline;
  final List<String> highlights;
  final List<RiskItem> risks;
  final List<String> recommendations;
  final DateTime generatedAt;

  const ExecutiveSummary({
    required this.headline,
    required this.highlights,
    required this.risks,
    required this.recommendations,
    required this.generatedAt,
  });
}

class ChatMessage {
  final String id;
  final String text;
  final bool fromUser;
  final DateTime sentAt;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.fromUser,
    required this.sentAt,
  });
}
