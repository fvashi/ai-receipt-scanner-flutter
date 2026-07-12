import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'app/app.dart';
import 'app/boot_error_page.dart';
import 'app/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp();
    await configureDependencies();
  } catch (error) {
    // Without this, a thrown error here (e.g. Firebase not configured)
    // would halt main() silently — runApp() never runs, and the user just
    // sees the native Android launch background forever with no clue why.
    runApp(BootErrorApp(error: error));
    return;
  }

  runApp(const ReceiptAIApp());
}
