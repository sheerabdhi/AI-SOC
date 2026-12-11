import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const AISocApp());
}

// ============================================================
// COLORS
// ============================================================

const Color backgroundColor = Color(0xFF07111F);
const Color sidebarColor = Color(0xFF0A1628);
const Color cardColor = Color(0xFF0E1D33);
const Color cardHoverColor = Color(0xFF132744);
const Color primaryBlue = Color(0xFF1976D2);
const Color brightBlue = Color(0xFF2196F3);
const Color textPrimary = Color(0xFFE8F1FF);
const Color textSecondary = Color(0xFF91A4BE);
const Color borderColor = Color(0xFF1B3557);

// ============================================================
// APP
// ============================================================

class AISocApp extends StatelessWidget {
  const AISocApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI-SOC Security Platform',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: backgroundColor,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlue,
          brightness: Brightness.dark,
        ),
      ),
      home: const DashboardPage(),
    );
  }
}

// ============================================================
// DASHBOARD
// ============================================================

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String selectedPage = 'Dashboard';

  void openPage(String page) {
    setState(() {
      selectedPage = page;
    });
  }

  Widget getCurrentPage() {
    switch (selectedPage) {
      case 'Security Logs':
        return const SecurityLogsPage();

      case 'Alerts':
        return const AlertsPage();

      case 'Incidents':
        return const IncidentsPage();

      case 'AI Threat Detection':
         return const AIThreatDetectionPage();

      case 'Automated Response':
        return const AutomatedResponsePage();

      case 'Risk Analysis':
        return const RiskAnalysisPage();

      default:
        return DashboardHome(
          onNavigate: openPage,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // ==================================================
          // SIDEBAR
          // ==================================================

          Container(
            width: 250,
            color: sidebarColor,
            child: Column(
              children: [
                const SizedBox(height: 30),

                // LOGO
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: primaryBlue.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.shield_rounded,
                        color: brightBlue,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'AI-SOC',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: textPrimary,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                const Text(
                  'Security Operations Center',
                  style: TextStyle(
                    color: textSecondary,
                    fontSize: 11,
                  ),
                ),

                const SizedBox(height: 35),

                // MENU
                _menuItem(
                  Icons.dashboard_rounded,
                  'Dashboard',
                ),

                _menuItem(
                  Icons.receipt_long_rounded,
                  'Security Logs',
                ),

                _menuItem(
                  Icons.warning_amber_rounded,
                  'Alerts',
                ),

                _menuItem(
                  Icons.security_rounded,
                  'Incidents',
                ),

                _menuItem(
                  Icons.psychology_rounded,
                  'AI Threat Detection',
                ),

                _menuItem(
                  Icons.flash_on_rounded,
                  'Automated Response',
                ),

                _menuItem(
                  Icons.analytics_rounded,
                  'Risk Analysis',
                ),

                const Spacer(),

                // SYSTEM STATUS
                Container(
                  margin: const EdgeInsets.all(15),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D2237),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: borderColor,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          color: Colors.greenAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'SYSTEM STATUS',
                            style: TextStyle(
                              fontSize: 10,
                              color: textSecondary,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'ONLINE',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.greenAccent,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ==================================================
          // MAIN CONTENT
          // ==================================================

          Expanded(
            child: getCurrentPage(),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(
    IconData icon,
    String title,
  ) {
    final bool selected = selectedPage == title;

    return InkWell(
      onTap: () => openPage(title),
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 4,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 13,
        ),
        decoration: BoxDecoration(
          color: selected
              ? primaryBlue.withOpacity(0.18)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: selected
              ? Border.all(
                  color: primaryBlue.withOpacity(0.35),
                )
              : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: selected
                  ? brightBlue
                  : textSecondary,
            ),
            const SizedBox(width: 13),
            Text(
              title,
              style: TextStyle(
                color: selected
                    ? textPrimary
                    : textSecondary,
                fontSize: 13,
                fontWeight: selected
                    ? FontWeight.w600
                    : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// DASHBOARD HOME
// ============================================================

class DashboardHome extends StatelessWidget {
  final Function(String) onNavigate;

  const DashboardHome({
    super.key,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Security Dashboard',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: textPrimary,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Real-time overview of your AI-powered security operations.',
            style: TextStyle(
              color: textSecondary,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 30),

          GridView.count(
            crossAxisCount: 4,
            crossAxisSpacing: 18,
            mainAxisSpacing: 18,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.8,
            children: [
              _dashboardCard(
                'Total Logs',
                '4',
                Icons.receipt_long_rounded,
                brightBlue,
                'Security Logs',
              ),
              _dashboardCard(
                'Alerts',
                '2',
                Icons.warning_amber_rounded,
                Colors.orangeAccent,
                'Alerts',
              ),
              _dashboardCard(
                'Incidents',
                '2',
                Icons.security_rounded,
                Colors.redAccent,
                'Incidents',
              ),
              _dashboardCard(
                'Avg Risk',
                '90%',
                Icons.speed_rounded,
                Colors.purpleAccent,
                'Risk Analysis',
              ),
            ],
          ),

          const SizedBox(height: 18),

          GridView.count(
            crossAxisCount: 4,
            crossAxisSpacing: 18,
            mainAxisSpacing: 18,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.8,
            children: [
              _dashboardCard(
                'High-Risk Logs',
                '3',
                Icons.dangerous_rounded,
                Colors.redAccent,
                'Security Logs',
              ),
              _dashboardCard(
                'Open Alerts',
                '2',
                Icons.notifications_active_rounded,
                Colors.orangeAccent,
                'Alerts',
              ),
              _dashboardCard(
                'Open Incidents',
                '1',
                Icons.error_outline_rounded,
                Colors.redAccent,
                'Incidents',
              ),
              _dashboardCard(
                'Contained',
                '1',
                Icons.check_circle_rounded,
                Colors.greenAccent,
                'Incidents',
              ),
            ],
          ),

          const SizedBox(height: 30),

          // SYSTEM STATUS
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: borderColor,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.greenAccent.withOpacity(0.10),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle_rounded,
                    color: Colors.greenAccent,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 18),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AI-SOC System Status',
                      style: TextStyle(
                        color: textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'ONLINE',
                      style: TextStyle(
                        color: Colors.greenAccent,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dashboardCard(
    String title,
    String value,
    IconData icon,
    Color color,
    String page,
  ) {
    return InkWell(
      onTap: () => onNavigate(page),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: borderColor,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: color,
                size: 25,
              ),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: textSecondary,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    color: textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// SECURITY LOGS PAGE
// ============================================================

class SecurityLogsPage extends StatefulWidget {
  const SecurityLogsPage({super.key});

  @override
  State<SecurityLogsPage> createState() => _SecurityLogsPageState();
}

class _SecurityLogsPageState extends State<SecurityLogsPage> {
  List<dynamic> logs = [];
  bool loading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchLogs();
  }

  Future<void> fetchLogs() async {
    setState(() {
      loading = true;
      errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse('http://localhost:8080/api/logs'),
      );

      if (response.statusCode == 200) {
        setState(() {
          logs = jsonDecode(response.body);
          loading = false;
        });
      } else {
        setState(() {
          errorMessage =
              'Server returned status ${response.statusCode}';
          loading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage =
            'Unable to connect to AI-SOC backend.';
        loading = false;
      });
    }
  }

  Color severityColor(String severity) {
    switch (severity.toUpperCase()) {
      case 'HIGH':
        return Colors.redAccent;

      case 'MEDIUM':
        return Colors.orangeAccent;

      case 'LOW':
        return Colors.greenAccent;

      default:
        return textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Padding(
            padding: const EdgeInsets.fromLTRB(
              30,
              30,
              30,
              20,
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Security Logs',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        'Monitor authentication and security events.',
                        style: TextStyle(
                          color: textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                // REFRESH BUTTON
                ElevatedButton.icon(
                  onPressed: loading ? null : fetchLogs,
                  icon: const Icon(
                    Icons.refresh_rounded,
                    size: 18,
                  ),
                  label: const Text('Refresh'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // CONTENT
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
              ),
              child: loading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: brightBlue,
                      ),
                    )
                  : errorMessage != null
                      ? _errorWidget()
                      : logs.isEmpty
                          ? _emptyWidget()
                          : _logsTable(),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // LOG TABLE
  // ==========================================================

  Widget _logsTable() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Column(
        children: [
          // TABLE HEADER
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF102542),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: const Row(
              children: [
                SizedBox(
                  width: 55,
                  child: Text(
                    'ID',
                    style: TextStyle(
                      color: textSecondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                SizedBox(
                  width: 120,
                  child: Text(
                    'USERNAME',
                    style: TextStyle(
                      color: textSecondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: Text(
                    'IP ADDRESS',
                    style: TextStyle(
                      color: textSecondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: Text(
                    'EVENT',
                    style: TextStyle(
                      color: textSecondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    'MESSAGE',
                    style: TextStyle(
                      color: textSecondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                SizedBox(
                  width: 100,
                  child: Text(
                    'SEVERITY',
                    style: TextStyle(
                      color: textSecondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // TABLE ROWS
          Expanded(
            child: ListView.builder(
              itemCount: logs.length,
              itemBuilder: (context, index) {
                final log = logs[index];

                final String severity =
                    log['severity']?.toString() ?? 'UNKNOWN';

                final Color severityClr =
                    severityColor(severity);

                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 17,
                  ),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: borderColor,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      // ID
                      SizedBox(
                        width: 55,
                        child: Text(
                          '${log['id']}',
                          style: const TextStyle(
                            color: textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ),

                      // USERNAME
                      SizedBox(
                        width: 120,
                        child: Text(
                          '${log['username']}',
                          style: const TextStyle(
                            color: textPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),

                      // IP
                      SizedBox(
                        width: 150,
                        child: Text(
                          '${log['ipAddress']}',
                          style: const TextStyle(
                            color: brightBlue,
                            fontFamily: 'monospace',
                            fontSize: 12,
                          ),
                        ),
                      ),

                      // EVENT
                      SizedBox(
                        width: 150,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: primaryBlue.withOpacity(0.12),
                            borderRadius:
                                BorderRadius.circular(6),
                          ),
                          child: Text(
                            '${log['eventType']}',
                            style: const TextStyle(
                              color: brightBlue,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      // MESSAGE
                      Expanded(
                        child: Text(
                          '${log['message']}',
                          style: const TextStyle(
                            color: textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ),

                      // SEVERITY
                      SizedBox(
                        width: 100,
                        child: Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: severityClr,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              severity,
                              style: TextStyle(
                                color: severityClr,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // ERROR
  // ==========================================================

  Widget _errorWidget() {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: Colors.redAccent.withOpacity(0.3),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              color: Colors.redAccent,
              size: 50,
            ),
            const SizedBox(height: 15),
            const Text(
              'Backend Connection Failed',
              style: TextStyle(
                color: textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              errorMessage!,
              style: const TextStyle(
                color: textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: fetchLogs,
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // EMPTY
  // ==========================================================

  Widget _emptyWidget() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.receipt_long_rounded,
            color: textSecondary,
            size: 50,
          ),
          SizedBox(height: 15),
          Text(
            'No security logs found',
            style: TextStyle(
              color: textPrimary,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// ALERTS PAGE
// ============================================================

class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});

  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
  List<dynamic> alerts = [];
  bool loading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchAlerts();
  }

  Future<void> fetchAlerts() async {
    setState(() {
      loading = true;
      errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse('http://localhost:8080/api/alerts'),
      );

      if (response.statusCode == 200) {
        setState(() {
          alerts = jsonDecode(response.body);
          loading = false;
        });
      } else {
        setState(() {
          errorMessage =
              'Server returned status ${response.statusCode}';
          loading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage =
            'Unable to connect to AI-SOC backend.';
        loading = false;
      });
    }
  }

  Color riskColor(int risk) {
    if (risk >= 90) {
      return Colors.redAccent;
    } else if (risk >= 60) {
      return Colors.orangeAccent;
    } else {
      return Colors.greenAccent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ==================================================
          // HEADER
          // ==================================================

          Padding(
            padding: const EdgeInsets.fromLTRB(
              30,
              30,
              30,
              20,
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Security Alerts',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        'Monitor detected security threats and alert activity.',
                        style: TextStyle(
                          color: textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                ElevatedButton.icon(
                  onPressed: loading ? null : fetchAlerts,
                  icon: const Icon(
                    Icons.refresh_rounded,
                    size: 18,
                  ),
                  label: const Text('Refresh'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ==================================================
          // CONTENT
          // ==================================================

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
              ),
              child: loading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: brightBlue,
                      ),
                    )
                  : errorMessage != null
                      ? _errorWidget()
                      : alerts.isEmpty
                          ? _emptyWidget()
                          : _alertsList(),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // ALERT LIST
  // ==========================================================

  Widget _alertsList() {
    return ListView.builder(
      itemCount: alerts.length,
      itemBuilder: (context, index) {
        final alert = alerts[index];

        final int risk =
            int.tryParse(
                  alert['riskScore'].toString(),
                ) ??
                0;

        final Color color = riskColor(risk);

        return Container(
          margin: const EdgeInsets.only(
            bottom: 16,
          ),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: borderColor,
            ),
          ),
          child: Row(
            children: [
              // ==================================================
              // ALERT ICON
              // ==================================================

              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.warning_amber_rounded,
                  color: color,
                  size: 28,
                ),
              ),

              const SizedBox(width: 18),

              // ==================================================
              // ALERT INFORMATION
              // ==================================================

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          '${alert['alertType']}',
                          style: const TextStyle(
                            color: textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Container(
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color:
                                Colors.redAccent.withOpacity(0.10),
                            borderRadius:
                                BorderRadius.circular(6),
                          ),
                          child: Text(
                            '${alert['status']}',
                            style: const TextStyle(
                              color: Colors.redAccent,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '${alert['description']}',
                      style: const TextStyle(
                        color: textSecondary,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        const Icon(
                          Icons.computer_rounded,
                          size: 15,
                          color: textSecondary,
                        ),

                        const SizedBox(width: 6),

                        Text(
                          '${alert['ipAddress']}',
                          style: const TextStyle(
                            color: brightBlue,
                            fontFamily: 'monospace',
                            fontSize: 12,
                          ),
                        ),

                        const SizedBox(width: 25),

                        const Icon(
                          Icons.tag_rounded,
                          size: 15,
                          color: textSecondary,
                        ),

                        const SizedBox(width: 4),

                        Text(
                          'Alert #${alert['id']}',
                          style: const TextStyle(
                            color: textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 25),

              // ==================================================
              // RISK SCORE
              // ==================================================

              Container(
                width: 105,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: color.withOpacity(0.25),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      '$risk%',
                      style: TextStyle(
                        color: color,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 3),

                    const Text(
                      'RISK SCORE',
                      style: TextStyle(
                        color: textSecondary,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ==========================================================
  // ERROR
  // ==========================================================

  Widget _errorWidget() {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: Colors.redAccent.withOpacity(0.3),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              color: Colors.redAccent,
              size: 50,
            ),

            const SizedBox(height: 15),

            const Text(
              'Backend Connection Failed',
              style: TextStyle(
                color: textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              errorMessage!,
              style: const TextStyle(
                color: textSecondary,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: fetchAlerts,
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // EMPTY
  // ==========================================================

  Widget _emptyWidget() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle_outline_rounded,
            color: Colors.greenAccent,
            size: 55,
          ),

          SizedBox(height: 15),

          Text(
            'No active alerts',
            style: TextStyle(
              color: textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 6),

          Text(
            'The security system has no active alerts.',
            style: TextStyle(
              color: textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// SIMPLE PAGE
// ============================================================

class SimplePage extends StatelessWidget {
  final String title;
  final IconData icon;
  final String description;

  const SimplePage({
    super.key,
    required this.title,
    required this.icon,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(40),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: borderColor,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: brightBlue,
                size: 60,
              ),
              const SizedBox(height: 20),
              Text(
                title,
                style: const TextStyle(
                  color: textPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                description,
                style: const TextStyle(
                  color: textSecondary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Module ready for API integration',
                style: TextStyle(
                  color: brightBlue,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class IncidentsPage extends StatefulWidget {
  const IncidentsPage({super.key});

  @override
  State<IncidentsPage> createState() => _IncidentsPageState();
}

class _IncidentsPageState extends State<IncidentsPage> {
  List<dynamic> incidents = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchIncidents();
  }

  Future<void> fetchIncidents() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse('http://localhost:8080/api/incidents'),
      );

      if (response.statusCode == 200) {
        setState(() {
          incidents = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage =
              'Failed to load incidents (${response.statusCode})';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Unable to connect to the backend.';
        isLoading = false;
      });
    }
  }

  Color getRiskColor(int risk) {
    if (risk >= 90) {
      return Colors.redAccent;
    } else if (risk >= 60) {
      return Colors.orangeAccent;
    } else {
      return Colors.greenAccent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.security_rounded,
                color: brightBlue,
                size: 28,
              ),
              const SizedBox(width: 12),
              const Text(
                'Security Incidents',
                style: TextStyle(
                  color: textPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: fetchIncidents,
                icon: const Icon(
                  Icons.refresh_rounded,
                  color: textSecondary,
                ),
                tooltip: 'Refresh',
              ),
            ],
          ),

          const SizedBox(height: 8),

          const Text(
            'Track detected security incidents and their current status.',
            style: TextStyle(
              color: textSecondary,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 24),

          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: brightBlue,
                    ),
                  )
                : errorMessage != null
                    ? Center(
                        child: Text(
                          errorMessage!,
                          style: const TextStyle(
                            color: Colors.redAccent,
                            fontSize: 15,
                          ),
                        ),
                      )
                    : incidents.isEmpty
                        ? const Center(
                            child: Text(
                              'No security incidents found.',
                              style: TextStyle(
                                color: textSecondary,
                                fontSize: 15,
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: incidents.length,
                            itemBuilder: (context, index) {
                              final incident = incidents[index];

                              final int risk =
                                  incident['riskScore'] ?? 0;

                              final String status =
                                  incident['status'] ?? 'UNKNOWN';

                              final Color riskColor =
                                  getRiskColor(risk);

                              return Container(
                                margin: const EdgeInsets.only(
                                  bottom: 16,
                                ),
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: cardColor,
                                  borderRadius:
                                      BorderRadius.circular(14),
                                  border: Border.all(
                                    color: borderColor,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.warning_rounded,
                                          color: riskColor,
                                          size: 25,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            incident['title'] ??
                                                'Unknown Incident',
                                            style: const TextStyle(
                                              color: textPrimary,
                                              fontSize: 18,
                                              fontWeight:
                                                  FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding:
                                              const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: riskColor.withValues(
                                              alpha: 0.15,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            'RISK $risk',
                                            style: TextStyle(
                                              color: riskColor,
                                              fontSize: 12,
                                              fontWeight:
                                                  FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 14),

                                    Text(
                                      incident['description'] ?? '',
                                      style: const TextStyle(
                                        color: textSecondary,
                                        fontSize: 14,
                                      ),
                                    ),

                                    const SizedBox(height: 18),

                                    Wrap(
                                      spacing: 24,
                                      runSpacing: 12,
                                      children: [
                                        _IncidentInfo(
                                          icon: Icons.language,
                                          label: 'IP Address',
                                          value:
                                              incident['ipAddress'] ??
                                                  'Unknown',
                                        ),
                                        _IncidentInfo(
                                          icon: Icons.person_outline,
                                          label: 'Assigned To',
                                          value:
                                              incident['assignedTo'] ??
                                                  'Unassigned',
                                        ),
                                        _IncidentInfo(
                                          icon: Icons.info_outline,
                                          label: 'Status',
                                          value: status,
                                        ),
                                        _IncidentInfo(
                                          icon: Icons.tag,
                                          label: 'Incident ID',
                                          value:
                                              '${incident['id'] ?? '-'}',
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}

class _IncidentInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _IncidentInfo({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: textSecondary,
          size: 17,
        ),
        const SizedBox(width: 7),
        Text(
          '$label: ',
          style: const TextStyle(
            color: textSecondary,
            fontSize: 13,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class RiskAnalysisPage extends StatefulWidget {
  const RiskAnalysisPage({super.key});

  @override
  State<RiskAnalysisPage> createState() => _RiskAnalysisPageState();
}

class _RiskAnalysisPageState extends State<RiskAnalysisPage> {
  Map<String, dynamic>? stats;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchRiskAnalysis();
  }

  Future<void> fetchRiskAnalysis() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse('http://localhost:8080/api/dashboard/stats'),
      );

      if (response.statusCode == 200) {
        setState(() {
          stats = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage =
              'Failed to load risk analysis (${response.statusCode})';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Unable to connect to the backend.';
        isLoading = false;
      });
    }
  }

  Widget riskCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: color,
            size: 30,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: textSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: const TextStyle(
                    color: textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.analytics_rounded,
                color: brightBlue,
                size: 28,
              ),
              const SizedBox(width: 12),
              const Text(
                'Risk Analysis',
                style: TextStyle(
                  color: textPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: fetchRiskAnalysis,
                icon: const Icon(
                  Icons.refresh_rounded,
                  color: textSecondary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          const Text(
            'Analyze security risks and current threat levels.',
            style: TextStyle(
              color: textSecondary,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 30),

          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: brightBlue,
                    ),
                  )
                : errorMessage != null
                    ? Center(
                        child: Text(
                          errorMessage!,
                          style: const TextStyle(
                            color: Colors.redAccent,
                          ),
                        ),
                      )
                    : stats == null
                        ? const Center(
                            child: Text(
                              'No risk data available.',
                              style: TextStyle(
                                color: textSecondary,
                              ),
                            ),
                          )
                        : SingleChildScrollView(
                            child: Wrap(
                              spacing: 18,
                              runSpacing: 18,
                              children: [
                                riskCard(
                                  'Average Alert Risk',
                                  '${stats!['averageAlertRisk']}%',
                                  Icons.speed_rounded,
                                  Colors.orangeAccent,
                                ),
                                riskCard(
                                  'High-Risk Logs',
                                  '${stats!['highRiskLogs']}',
                                  Icons.warning_rounded,
                                  Colors.redAccent,
                                ),
                                riskCard(
                                  'Open Alerts',
                                  '${stats!['openAlerts']}',
                                  Icons.notifications_active_rounded,
                                  Colors.orangeAccent,
                                ),
                                riskCard(
                                  'Open Incidents',
                                  '${stats!['openIncidents']}',
                                  Icons.error_outline_rounded,
                                  Colors.redAccent,
                                ),
                                riskCard(
                                  'Contained Incidents',
                                  '${stats!['containedIncidents']}',
                                  Icons.verified_user_rounded,
                                  Colors.greenAccent,
                                ),
                                riskCard(
                                  'Total Incidents',
                                  '${stats!['totalIncidents']}',
                                  Icons.security_rounded,
                                  brightBlue,
                                ),
                              ],
                            ),
                          ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// AUTOMATED RESPONSE PAGE
// ============================================================

class AutomatedResponsePage extends StatefulWidget {
  const AutomatedResponsePage({super.key});

  @override
  State<AutomatedResponsePage> createState() =>
      _AutomatedResponsePageState();
}

class _AutomatedResponsePageState
    extends State<AutomatedResponsePage> {
  List<dynamic> incidents = [];
  bool isLoading = true;
  String? errorMessage;
  int? processingIncidentId;

  @override
  void initState() {
    super.initState();
    fetchIncidents();
  }

  Future<void> fetchIncidents() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse('http://localhost:8080/api/incidents'),
      );

      if (response.statusCode == 200) {
        setState(() {
          incidents = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage =
              'Failed to load incidents (${response.statusCode})';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage =
            'Unable to connect to AI-SOC backend.';
        isLoading = false;
      });
    }
  }

  Color getRiskColor(int risk) {
    if (risk >= 90) {
      return Colors.redAccent;
    } else if (risk >= 60) {
      return Colors.orangeAccent;
    } else {
      return Colors.greenAccent;
    }
  }

  Color getStatusColor(String status) {
    switch (status.toUpperCase()) {
      case 'CONTAINED':
        return Colors.greenAccent;
      case 'OPEN':
        return Colors.orangeAccent;
      default:
        return textSecondary;
    }
  }

  // ==========================================================
  // AUTOMATED RESPONSE ACTION
  // ==========================================================

  Future<void> executeResponse(int incidentId) async {
    setState(() {
      processingIncidentId = incidentId;
    });

    try {
      // IMPORTANT:
      // Replace this URL with the exact automated-response
      // endpoint from your Spring Boot backend.
      final response = await http.post(
        Uri.parse(
          'http://localhost:8080/api/incidents/$incidentId/contain',
        ),
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Automated response executed successfully.',
            ),
            backgroundColor: Colors.green,
          ),
        );

        await fetchIncidents();
      } else {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Response failed (${response.statusCode})',
            ),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to execute automated response.',
          ),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          processingIncidentId = null;
        });
      }
    }
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================================================
          // HEADER
          // ====================================================

          Padding(
            padding: const EdgeInsets.fromLTRB(
              30,
              30,
              30,
              20,
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Automated Response',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        'Execute automated security response actions '
                        'for detected incidents.',
                        style: TextStyle(
                          color: textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                ElevatedButton.icon(
                  onPressed:
                      isLoading ? null : fetchIncidents,
                  icon: const Icon(
                    Icons.refresh_rounded,
                    size: 18,
                  ),
                  label: const Text('Refresh'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ====================================================
          // CONTENT
          // ====================================================

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
              ),
              child: isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: brightBlue,
                      ),
                    )
                  : errorMessage != null
                      ? _errorWidget()
                      : incidents.isEmpty
                          ? _emptyWidget()
                          : _incidentList(),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // INCIDENT LIST
  // ==========================================================

  Widget _incidentList() {
    return ListView.builder(
      itemCount: incidents.length,
      itemBuilder: (context, index) {
        final incident = incidents[index];

        final int id = incident['id'] ?? 0;

        final int risk =
            int.tryParse(
                  incident['riskScore'].toString(),
                ) ??
                0;

        final String status =
            incident['status']?.toString() ??
                'UNKNOWN';

        final Color riskColor =
            getRiskColor(risk);

        final Color statusColor =
            getStatusColor(status);

        final bool isContained =
            status.toUpperCase() == 'CONTAINED';

        final bool isProcessing =
            processingIncidentId == id;

        return Container(
          margin: const EdgeInsets.only(
            bottom: 16,
          ),
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius:
                BorderRadius.circular(15),
            border: Border.all(
              color: borderColor,
            ),
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              // =================================================
              // TITLE
              // =================================================

              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: riskColor.withOpacity(0.12),
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                    child: Icon(
                      isContained
                          ? Icons.check_circle_rounded
                          : Icons.flash_on_rounded,
                      color: isContained
                          ? Colors.greenAccent
                          : riskColor,
                      size: 28,
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          incident['title'] ??
                              'Security Incident',
                          style: const TextStyle(
                            color: textPrimary,
                            fontSize: 17,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Incident #$id',
                          style: const TextStyle(
                            color: textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // STATUS
                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor
                          .withOpacity(0.12),
                      borderRadius:
                          BorderRadius.circular(20),
                      border: Border.all(
                        color: statusColor
                            .withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 11,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // =================================================
              // DESCRIPTION
              // =================================================

              Text(
                incident['description'] ?? '',
                style: const TextStyle(
                  color: textSecondary,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 18),

              // =================================================
              // DETAILS
              // =================================================

              Wrap(
                spacing: 25,
                runSpacing: 12,
                children: [
                  _ResponseInfo(
                    icon: Icons.language,
                    label: 'IP Address',
                    value:
                        incident['ipAddress'] ??
                            'Unknown',
                  ),
                  _ResponseInfo(
                    icon: Icons.speed_rounded,
                    label: 'Risk',
                    value: '$risk',
                  ),
                  _ResponseInfo(
                    icon: Icons.person_outline,
                    label: 'Assigned To',
                    value:
                        incident['assignedTo'] ??
                            'Unassigned',
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // =================================================
              // RESPONSE ACTION
              // =================================================

              Row(
                children: [
                  const Icon(
                    Icons.shield_rounded,
                    color: brightBlue,
                    size: 20,
                  ),

                  const SizedBox(width: 8),

                  const Expanded(
                    child: Text(
                      'Automated Security Response',
                      style: TextStyle(
                        color: textPrimary,
                        fontSize: 13,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
                  ),

                  if (isContained)
                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.greenAccent
                            .withOpacity(0.10),
                        borderRadius:
                            BorderRadius.circular(8),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            color:
                                Colors.greenAccent,
                            size: 17,
                          ),
                          SizedBox(width: 7),
                          Text(
                            'Already Contained',
                            style: TextStyle(
                              color:
                                  Colors.greenAccent,
                              fontSize: 12,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: isProcessing
                          ? null
                          : () => executeResponse(id),
                      icon: isProcessing
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child:
                                  CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(
                              Icons.flash_on_rounded,
                              size: 17,
                            ),
                      label: Text(
                        isProcessing
                            ? 'Executing...'
                            : 'Execute Response',
                      ),
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            primaryBlue,
                        foregroundColor:
                            Colors.white,
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(8),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // ==========================================================
  // ERROR
  // ==========================================================

  Widget _errorWidget() {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius:
              BorderRadius.circular(15),
          border: Border.all(
            color:
                Colors.redAccent.withOpacity(0.3),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              color: Colors.redAccent,
              size: 50,
            ),
            const SizedBox(height: 15),
            const Text(
              'Backend Connection Failed',
              style: TextStyle(
                color: textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              errorMessage!,
              style: const TextStyle(
                color: textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: fetchIncidents,
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // EMPTY
  // ==========================================================

  Widget _emptyWidget() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle_outline_rounded,
            color: Colors.greenAccent,
            size: 55,
          ),
          SizedBox(height: 15),
          Text(
            'No incidents available',
            style: TextStyle(
              color: textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'There are no incidents requiring automated response.',
            style: TextStyle(
              color: textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}


// ============================================================
// RESPONSE INFO
// ============================================================

class _ResponseInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ResponseInfo({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: textSecondary,
          size: 16,
        ),
        const SizedBox(width: 7),
        Text(
          '$label: ',
          style: const TextStyle(
            color: textSecondary,
            fontSize: 12,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: textPrimary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// ============================================================
// AI THREAT DETECTION PAGE
// ============================================================

class AIThreatDetectionPage extends StatefulWidget {
  const AIThreatDetectionPage({super.key});

  @override
  State<AIThreatDetectionPage> createState() =>
      _AIThreatDetectionPageState();
}

class _AIThreatDetectionPageState
    extends State<AIThreatDetectionPage> {
  final TextEditingController usernameController =
      TextEditingController();

  final TextEditingController ipController =
      TextEditingController();

  final TextEditingController eventController =
      TextEditingController();

  final TextEditingController messageController =
      TextEditingController();

  String selectedSeverity = 'HIGH';

  bool isAnalyzing = false;

  String? resultMessage;
  bool? threatDetected;

  @override
  void dispose() {
    usernameController.dispose();
    ipController.dispose();
    eventController.dispose();
    messageController.dispose();
    super.dispose();
  }

  // ==========================================================
  // ANALYZE THREAT
  // ==========================================================

  Future<void> analyzeThreat() async {
    if (usernameController.text.trim().isEmpty ||
        ipController.text.trim().isEmpty ||
        eventController.text.trim().isEmpty ||
        messageController.text.trim().isEmpty) {
      setState(() {
        resultMessage =
            'Please fill in all the fields before analyzing.';
        threatDetected = null;
      });
      return;
    }

    setState(() {
      isAnalyzing = true;
      resultMessage = null;
      threatDetected = null;
    });

    try {
      // IMPORTANT:
      // SecurityLog.java uses "eventType", not "event".

      final body = {
        'username': usernameController.text.trim(),
        'ipAddress': ipController.text.trim(),
        'eventType': eventController.text.trim(),
        'message': messageController.text.trim(),
        'severity': selectedSeverity,
      };

      final response = await http.post(
        Uri.parse(
          'http://localhost:8080/api/threats/check',
        ),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        final responseText = response.body;

        final bool detected =
            responseText.toLowerCase().contains('threat detected');

        setState(() {
          resultMessage = responseText;
          threatDetected = detected;
          isAnalyzing = false;
        });
      } else {
        setState(() {
          resultMessage =
              'Server returned status ${response.statusCode}\n\n'
              '${response.body}';
          threatDetected = null;
          isAnalyzing = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        resultMessage =
            'Unable to connect to AI-SOC backend.\n\n'
            'Make sure Spring Boot is running on port 8080.';
        threatDetected = null;
        isAnalyzing = false;
      });
    }
  }

  // ==========================================================
  // CLEAR FORM
  // ==========================================================

  void clearForm() {
    usernameController.clear();
    ipController.clear();
    eventController.clear();
    messageController.clear();

    setState(() {
      selectedSeverity = 'HIGH';
      resultMessage = null;
      threatDetected = null;
    });
  }

  // ==========================================================
  // TEXT FIELD
  // ==========================================================

  Widget inputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          style: const TextStyle(
            color: textPrimary,
            fontSize: 13,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              color: textSecondary,
              fontSize: 13,
            ),
            prefixIcon: Icon(
              icon,
              color: textSecondary,
              size: 19,
            ),
            filled: true,
            fillColor: const Color(0xFF0A182B),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: borderColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: brightBlue,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // SEVERITY DROPDOWN
  // ==========================================================

  Widget severityDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Severity',
          style: TextStyle(
            color: textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: selectedSeverity,
          dropdownColor: cardColor,
          style: const TextStyle(
            color: textPrimary,
            fontSize: 13,
          ),
          decoration: InputDecoration(
            prefixIcon: const Icon(
              Icons.priority_high_rounded,
              color: textSecondary,
              size: 19,
            ),
            filled: true,
            fillColor: const Color(0xFF0A182B),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: borderColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: brightBlue,
              ),
            ),
          ),
          items: const [
            DropdownMenuItem(
              value: 'LOW',
              child: Text('LOW'),
            ),
            DropdownMenuItem(
              value: 'MEDIUM',
              child: Text('MEDIUM'),
            ),
            DropdownMenuItem(
              value: 'HIGH',
              child: Text('HIGH'),
            ),
            DropdownMenuItem(
              value: 'CRITICAL',
              child: Text('CRITICAL'),
            ),
          ],
          onChanged: (value) {
            if (value != null) {
              setState(() {
                selectedSeverity = value;
              });
            }
          },
        ),
      ],
    );
  }

  // ==========================================================
  // RESULT CARD
  // ==========================================================

  Widget resultCard() {
    if (resultMessage == null) {
      return const SizedBox.shrink();
    }

    final bool isThreat = threatDetected == true;

    final Color resultColor = threatDetected == null
        ? Colors.orangeAccent
        : isThreat
            ? Colors.redAccent
            : Colors.greenAccent;

    final IconData resultIcon = threatDetected == null
        ? Icons.info_outline_rounded
        : isThreat
            ? Icons.warning_rounded
            : Icons.check_circle_rounded;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 25),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: resultColor.withOpacity(0.07),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: resultColor.withOpacity(0.30),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: resultColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              resultIcon,
              color: resultColor,
              size: 26,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  threatDetected == null
                      ? 'Analysis Result'
                      : isThreat
                          ? 'THREAT DETECTED'
                          : 'NO THREAT DETECTED',
                  style: TextStyle(
                    color: resultColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  resultMessage!,
                  style: const TextStyle(
                    color: textPrimary,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            // ==================================================
            // HEADER
            // ==================================================

            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: primaryBlue.withOpacity(0.12),
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.psychology_rounded,
                    color: brightBlue,
                    size: 28,
                  ),
                ),

                const SizedBox(width: 15),

                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AI Threat Detection',
                        style: TextStyle(
                          color: textPrimary,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        'Analyze security events and identify potential threats.',
                        style: TextStyle(
                          color: textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // ==================================================
            // INFORMATION CARD
            // ==================================================

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF0D2237),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: borderColor,
                ),
              ),
              child: const Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: brightBlue,
                    size: 22,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Enter the details of a security event below. '
                      'The backend threat detection service will analyze '
                      'the event and return a threat assessment.',
                      style: TextStyle(
                        color: textSecondary,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ==================================================
            // INPUT CARD
            // ==================================================

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: borderColor,
                ),
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Security Event Details',
                    style: TextStyle(
                      color: textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'Provide the event information for analysis.',
                    style: TextStyle(
                      color: textSecondary,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 22),

                  // USERNAME + IP
                  Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: inputField(
                          label: 'Username',
                          hint: 'e.g. sheerabdhi',
                          controller:
                              usernameController,
                          icon: Icons.person_outline,
                        ),
                      ),

                      const SizedBox(width: 20),

                      Expanded(
                        child: inputField(
                          label: 'IP Address',
                          hint: 'e.g. 192.168.1.20',
                          controller: ipController,
                          icon: Icons.language_rounded,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // EVENT + SEVERITY
                  Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: inputField(
                          label: 'Event Type',
                          hint: 'e.g. FAILED_LOGIN',
                          controller:
                              eventController,
                          icon: Icons.event_note_rounded,
                        ),
                      ),

                      const SizedBox(width: 20),

                      Expanded(
                        child: severityDropdown(),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // MESSAGE
                  inputField(
                    label: 'Security Message',
                    hint:
                        'Describe the security event...',
                    controller:
                        messageController,
                    icon: Icons.message_outlined,
                    maxLines: 4,
                  ),

                  const SizedBox(height: 25),

                  // ==================================================
                  // BUTTONS
                  // ==================================================

                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: isAnalyzing
                            ? null
                            : analyzeThreat,
                        icon: isAnalyzing
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child:
                                    CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(
                                Icons.psychology_rounded,
                                size: 19,
                              ),
                        label: Text(
                          isAnalyzing
                              ? 'Analyzing...'
                              : 'Analyze Threat',
                        ),
                        style:
                            ElevatedButton.styleFrom(
                          backgroundColor:
                              primaryBlue,
                          foregroundColor:
                              Colors.white,
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(10),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      OutlinedButton.icon(
                        onPressed:
                            isAnalyzing
                                ? null
                                : clearForm,
                        icon: const Icon(
                          Icons.clear_rounded,
                          size: 18,
                        ),
                        label: const Text('Clear'),
                        style:
                            OutlinedButton.styleFrom(
                          foregroundColor:
                              textSecondary,
                          side:
                              const BorderSide(
                            color: borderColor,
                          ),
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ==================================================
            // RESULT
            // ==================================================

            resultCard(),
          ],
        ),
      ),
    );
  }
}