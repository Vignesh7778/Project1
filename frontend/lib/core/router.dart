import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
// Import features later
import '../features/auth/login_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/cases/case_list_screen.dart';
import '../features/cases/create_case_screen.dart';
import '../features/cases/case_detail_screen.dart';
import '../features/evidence/upload_evidence_screen.dart';
import '../features/evidence/analysis_result_screen.dart';
import '../features/reports/report_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      // Add other routes here
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/cases',
        builder: (context, state) => const CaseListScreen(),
        routes: [
          GoRoute(
            path: 'create',
            builder: (context, state) => const CreateCaseScreen(),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) => CaseDetailScreen(caseId: state.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
        path: '/cases/:id/upload',
        builder: (context, state) => UploadEvidenceScreen(caseId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/evidence/:id/analyze',
        builder: (context, state) => AnalysisResultScreen(evidenceId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/cases/:id/report',
        builder: (context, state) => ReportScreen(caseId: state.pathParameters['id']!),
      ),
    ],
    redirect: (context, state) async {
      // Basic auth guard (placeholder)
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');
      final isLoggingIn = state.uri.toString() == '/login';
      
      if (token == null && !isLoggingIn) return '/login';
      if (token != null && isLoggingIn) return '/dashboard';
      
      return null;
    },
  );
});
