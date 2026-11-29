import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'state/ledger_state.dart';
import 'screens/nav_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final ledgerState = LedgerState();
  runApp(AccountantApp(state: ledgerState));
}

/// Root Application widget for Accountant suite.
class AccountantApp extends StatelessWidget {
  final LedgerState state;

  const AccountantApp({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Accountant',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: NavShell(state: state),
    );
  }
}
