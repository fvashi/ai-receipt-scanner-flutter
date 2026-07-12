// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:firebase_auth/firebase_auth.dart' as _i4;
import 'package:get_it/get_it.dart' as _i1;
import 'package:google_generative_ai/google_generative_ai.dart' as _i5;
import 'package:google_sign_in/google_sign_in.dart' as _i6;
import 'package:image_picker/image_picker.dart' as _i7;
import 'package:injectable/injectable.dart' as _i2;
import 'package:isar/isar.dart' as _i9;
import 'package:receipt_ai/app/auth_state_notifier.dart' as _i14;
import 'package:receipt_ai/app/register_module.dart' as _i34;
import 'package:receipt_ai/core/notifiers/expense_data_notifier.dart' as _i3;
import 'package:receipt_ai/core/notifiers/scanner_reset_notifier.dart' as _i10;
import 'package:receipt_ai/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i11;
import 'package:receipt_ai/features/auth/data/repositories/auth_repository_impl.dart'
    as _i13;
import 'package:receipt_ai/features/auth/domain/repositories/auth_repository.dart'
    as _i12;
import 'package:receipt_ai/features/auth/domain/usecases/sign_in_with_google.dart'
    as _i22;
import 'package:receipt_ai/features/auth/domain/usecases/sign_out.dart' as _i23;
import 'package:receipt_ai/features/auth/presentation/bloc/auth_bloc.dart'
    as _i24;
import 'package:receipt_ai/features/dashboard/presentation/bloc/dashboard_bloc.dart'
    as _i26;
import 'package:receipt_ai/features/expenses/data/repositories/expense_repository_impl.dart'
    as _i16;
import 'package:receipt_ai/features/expenses/domain/repositories/expense_repository.dart'
    as _i15;
import 'package:receipt_ai/features/expenses/domain/usecases/delete_expense.dart'
    as _i27;
import 'package:receipt_ai/features/expenses/domain/usecases/get_expenses.dart'
    as _i18;
import 'package:receipt_ai/features/expenses/domain/usecases/save_expense.dart'
    as _i19;
import 'package:receipt_ai/features/expenses/presentation/bloc/expense_bloc.dart'
    as _i28;
import 'package:receipt_ai/features/scanner/data/datasources/gemini_datasource.dart'
    as _i17;
import 'package:receipt_ai/features/scanner/data/datasources/image_picker_datasource.dart'
    as _i8;
import 'package:receipt_ai/features/scanner/data/repositories/scanner_repository_impl.dart'
    as _i21;
import 'package:receipt_ai/features/scanner/domain/entities/scanned_receipt.dart'
    as _i31;
import 'package:receipt_ai/features/scanner/domain/repositories/scanner_repository.dart'
    as _i20;
import 'package:receipt_ai/features/scanner/domain/usecases/capture_from_camera.dart'
    as _i25;
import 'package:receipt_ai/features/scanner/domain/usecases/pick_from_gallery.dart'
    as _i29;
import 'package:receipt_ai/features/scanner/domain/usecases/scan_receipt.dart'
    as _i32;
import 'package:receipt_ai/features/scanner/presentation/bloc/review_bloc.dart'
    as _i30;
import 'package:receipt_ai/features/scanner/presentation/bloc/scanner_bloc.dart'
    as _i33;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i1.GetIt> init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i3.ExpenseDataNotifier>(() => _i3.ExpenseDataNotifier());
    gh.lazySingleton<_i4.FirebaseAuth>(() => registerModule.firebaseAuth);
    gh.lazySingleton<_i5.GenerativeModel>(() => registerModule.geminiModel);
    gh.lazySingleton<_i6.GoogleSignIn>(() => registerModule.googleSignIn);
    gh.lazySingleton<_i7.ImagePicker>(() => registerModule.imagePicker);
    gh.factory<_i8.ImagePickerDataSource>(
        () => _i8.ImagePickerDataSource(gh<_i7.ImagePicker>()));
    await gh.factoryAsync<_i9.Isar>(
      () => registerModule.isar,
      preResolve: true,
    );
    gh.lazySingleton<_i10.ScannerResetNotifier>(
        () => _i10.ScannerResetNotifier());
    gh.lazySingleton<_i11.AuthRemoteDataSource>(
        () => _i11.AuthRemoteDataSourceImpl(
              gh<_i4.FirebaseAuth>(),
              gh<_i6.GoogleSignIn>(),
            ));
    gh.lazySingleton<_i12.AuthRepository>(
        () => _i13.AuthRepositoryImpl(gh<_i11.AuthRemoteDataSource>()));
    gh.lazySingleton<_i14.AuthStateNotifier>(
        () => _i14.AuthStateNotifier(gh<_i12.AuthRepository>()));
    gh.lazySingleton<_i15.ExpenseRepository>(() => _i16.ExpenseRepositoryImpl(
          gh<_i9.Isar>(),
          gh<_i3.ExpenseDataNotifier>(),
        ));
    gh.factory<_i17.GeminiDatasource>(
        () => _i17.GeminiDatasource(gh<_i5.GenerativeModel>()));
    gh.factory<_i18.GetExpenses>(
        () => _i18.GetExpenses(gh<_i15.ExpenseRepository>()));
    gh.factory<_i19.SaveExpense>(
        () => _i19.SaveExpense(gh<_i15.ExpenseRepository>()));
    gh.lazySingleton<_i20.ScannerRepository>(() => _i21.ScannerRepositoryImpl(
          gh<_i8.ImagePickerDataSource>(),
          gh<_i17.GeminiDatasource>(),
        ));
    gh.factory<_i22.SignInWithGoogle>(
        () => _i22.SignInWithGoogle(gh<_i12.AuthRepository>()));
    gh.factory<_i23.SignOut>(() => _i23.SignOut(gh<_i12.AuthRepository>()));
    gh.factory<_i24.AuthBloc>(() => _i24.AuthBloc(gh<_i22.SignInWithGoogle>()));
    gh.factory<_i25.CaptureFromCamera>(
        () => _i25.CaptureFromCamera(gh<_i20.ScannerRepository>()));
    gh.factory<_i26.DashboardBloc>(() => _i26.DashboardBloc(
          gh<_i18.GetExpenses>(),
          gh<_i3.ExpenseDataNotifier>(),
        ));
    gh.factory<_i27.DeleteExpense>(
        () => _i27.DeleteExpense(gh<_i15.ExpenseRepository>()));
    gh.factory<_i28.ExpenseBloc>(() => _i28.ExpenseBloc(
          gh<_i18.GetExpenses>(),
          gh<_i27.DeleteExpense>(),
          gh<_i3.ExpenseDataNotifier>(),
        ));
    gh.factory<_i29.PickFromGallery>(
        () => _i29.PickFromGallery(gh<_i20.ScannerRepository>()));
    gh.factoryParam<_i30.ReviewBloc, _i31.ScannedReceipt, dynamic>((
      receipt,
      _,
    ) =>
        _i30.ReviewBloc(
          gh<_i19.SaveExpense>(),
          receipt,
        ));
    gh.factory<_i32.ScanReceipt>(
        () => _i32.ScanReceipt(gh<_i20.ScannerRepository>()));
    gh.factory<_i33.ScannerBloc>(() => _i33.ScannerBloc(
          gh<_i25.CaptureFromCamera>(),
          gh<_i29.PickFromGallery>(),
          gh<_i32.ScanReceipt>(),
          gh<_i10.ScannerResetNotifier>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i34.RegisterModule {}
