import '../models/models.dart';

/// Mock data source. Swap for FastAPI/Firebase-backed repositories later.
class MockRepository {
  const MockRepository();

  static final _now = DateTime.now();

  UserProfile get user => const UserProfile(
        id: 'u1',
        name: 'Aakash Mehta',
        email: 'aakash@acmeretail.com',
        company: 'Acme Retail Pvt Ltd',
        role: 'Operations Director',
      );

  List<Kpi> get kpis => const [
        Kpi(label: 'Revenue', value: '\$1.24M', changePercent: 8.2),
        Kpi(label: 'Orders', value: '4,318', changePercent: 3.4),
        Kpi(label: 'Avg Order Value', value: '\$287', changePercent: -1.8),
        Kpi(label: 'Inventory Turnover', value: '5.6x', changePercent: 4.1),
        Kpi(label: 'Gross Margin', value: '34.2%', changePercent: 1.2),
        Kpi(label: 'Stockout Rate', value: '2.8%', changePercent: -12.5),
      ];

  List<TrendPoint> get salesTrend => const [
        TrendPoint('Jan', 82),
        TrendPoint('Feb', 95),
        TrendPoint('Mar', 88),
        TrendPoint('Apr', 104),
        TrendPoint('May', 118),
        TrendPoint('Jun', 124),
      ];

  List<TrendPoint> get categorySales => const [
        TrendPoint('Electronics', 412),
        TrendPoint('Apparel', 318),
        TrendPoint('Home', 256),
        TrendPoint('Grocery', 168),
        TrendPoint('Other', 86),
      ];

  List<BusinessReport> get reports => [
        BusinessReport(
          id: 'r1',
          fileName: 'Sales_Q2_2026.xlsx',
          type: ReportType.excel,
          status: ReportStatus.completed,
          uploadedAt: _now.subtract(const Duration(hours: 3)),
          sizeLabel: '2.4 MB',
        ),
        BusinessReport(
          id: 'r2',
          fileName: 'Inventory_June.csv',
          type: ReportType.csv,
          status: ReportStatus.processing,
          uploadedAt: _now.subtract(const Duration(hours: 5)),
          sizeLabel: '870 KB',
        ),
        BusinessReport(
          id: 'r3',
          fileName: 'Regional_Performance_May.pdf',
          type: ReportType.pdf,
          status: ReportStatus.completed,
          uploadedAt: _now.subtract(const Duration(days: 2)),
          sizeLabel: '5.1 MB',
        ),
        BusinessReport(
          id: 'r4',
          fileName: 'Supplier_Costs_May.xlsx',
          type: ReportType.excel,
          status: ReportStatus.failed,
          uploadedAt: _now.subtract(const Duration(days: 4)),
          sizeLabel: '1.2 MB',
        ),
        BusinessReport(
          id: 'r5',
          fileName: 'Sales_Q1_2026.xlsx',
          type: ReportType.excel,
          status: ReportStatus.completed,
          uploadedAt: _now.subtract(const Duration(days: 30)),
          sizeLabel: '2.1 MB',
        ),
      ];

  List<BusinessAlert> get alerts => [
        BusinessAlert(
          id: 'a1',
          title: 'Critical stock shortage',
          message: 'SKU EL-2041 (Wireless Earbuds) projected to stock out in 4 days at current sell-through.',
          severity: AlertSeverity.critical,
          createdAt: _now.subtract(const Duration(minutes: 32)),
        ),
        BusinessAlert(
          id: 'a2',
          title: 'Sales decline detected',
          message: 'Apparel category revenue down 14% week-over-week in the North region.',
          severity: AlertSeverity.warning,
          createdAt: _now.subtract(const Duration(hours: 2)),
        ),
        BusinessAlert(
          id: 'a3',
          title: 'New executive summary ready',
          message: 'Your Q2 sales briefing has been generated from Sales_Q2_2026.xlsx.',
          severity: AlertSeverity.info,
          createdAt: _now.subtract(const Duration(hours: 3)),
          read: true,
        ),
        BusinessAlert(
          id: 'a4',
          title: 'Margin pressure',
          message: 'Supplier costs in Home category up 6% — gross margin may fall below 30% next month.',
          severity: AlertSeverity.warning,
          createdAt: _now.subtract(const Duration(days: 1)),
          read: true,
        ),
      ];

  ExecutiveSummary get executiveSummary => ExecutiveSummary(
        headline: 'Q2 revenue up 8.2% with strong electronics momentum; inventory risk emerging in two SKUs.',
        highlights: const [
          'Revenue reached \$1.24M, an 8.2% increase over Q1, driven primarily by Electronics (+18%).',
          'Order volume grew 3.4% while average order value dipped 1.8%, suggesting discount-driven demand.',
          'Stockout rate improved 12.5% after the April replenishment policy change.',
          'North region underperformed: Apparel sales declined 14% week-over-week.',
        ],
        risks: const [
          RiskItem(
            title: 'Stockout risk: Wireless Earbuds (EL-2041)',
            detail: 'Projected out-of-stock in 4 days; reorder lead time is 9 days.',
            level: RiskLevel.high,
          ),
          RiskItem(
            title: 'Margin compression in Home category',
            detail: 'Supplier costs up 6%; margin trending toward 29.8% next month.',
            level: RiskLevel.medium,
          ),
          RiskItem(
            title: 'Apparel demand softness, North region',
            detail: 'Two consecutive weeks of decline; monitor before seasonal buy.',
            level: RiskLevel.medium,
          ),
        ],
        recommendations: const [
          'Expedite a purchase order for EL-2041 today to bridge the 9-day lead time.',
          'Renegotiate Home-category supplier contracts or pass through 2-3% price increase.',
          'Run a targeted North-region apparel promotion to clear ageing stock.',
          'Review discounting policy — AOV decline suggests over-reliance on promotions.',
        ],
        generatedAt: _now.subtract(const Duration(hours: 3)),
      );

  static const assistantSuggestions = [
    'What were my top selling products last month?',
    'Which SKUs are at risk of stockout?',
    'Summarize sales performance by region',
    'How is my gross margin trending?',
  ];

  /// Canned assistant replies keyed by rough topic; fallback is generic.
  String assistantReply(String query) {
    final q = query.toLowerCase();
    if (q.contains('top') || q.contains('best')) {
      return 'Your top products last month were:\n\n1. Wireless Earbuds (EL-2041) — \$48.2K\n2. Smart Watch S3 — \$36.7K\n3. Cotton Oxford Shirt — \$21.4K\n\nElectronics accounted for 33% of total revenue.';
    }
    if (q.contains('stock')) {
      return '2 SKUs are at risk:\n\n• EL-2041 Wireless Earbuds — stockout in ~4 days (HIGH)\n• HM-1108 Ceramic Cookware Set — stockout in ~11 days (MEDIUM)\n\nI recommend expediting a PO for EL-2041 today given the 9-day supplier lead time.';
    }
    if (q.contains('region')) {
      return 'Regional sales performance (Q2 to date):\n\n• South: \$412K (+12%)\n• West: \$338K (+9%)\n• East: \$296K (+6%)\n• North: \$194K (-4%) ⚠️\n\nNorth\'s decline is concentrated in Apparel, down 14% week-over-week.';
    }
    if (q.contains('margin')) {
      return 'Gross margin is currently 34.2%, up 1.2% from last quarter. However, Home category supplier costs rose 6% — without action, blended margin may dip to ~32.9% next month.';
    }
    return 'Based on your latest uploaded reports, overall business health is positive: revenue +8.2%, orders +3.4%. Key watch item is the EL-2041 stockout risk. Ask me about sales, inventory, margins, or regions for more detail.';
  }
}
