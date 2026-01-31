import 'package:mohafeth/app/app.dart' as app;

/// Entrypoint for the Mohafeth application.
///
/// This simply forwards to [app.main] which performs necessary
/// initialization before running the Flutter application.
Future<void> main() async {
  await app.main();
}
