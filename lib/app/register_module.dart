import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../core/constants/gemini_constants.dart';
import '../features/expenses/data/models/expense_model.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  FirebaseAuth get firebaseAuth => FirebaseAuth.instance;

  @lazySingleton
  GoogleSignIn get googleSignIn => GoogleSignIn();

  @lazySingleton
  ImagePicker get imagePicker => ImagePicker();

  @lazySingleton
  GenerativeModel get geminiModel => GenerativeModel(
        model: GeminiConstants.modelName,
        apiKey: GeminiConstants.apiKey,
      );

  @preResolve
  Future<Isar> get isar async {
    final directory = await getApplicationDocumentsDirectory();
    return Isar.open([ExpenseModelSchema], directory: directory.path);
  }
}
