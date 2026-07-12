import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/injection.dart';
import '../../../../app/router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/scanner_bloc.dart';
import '../widgets/scanner_capture_buttons.dart';
import '../widgets/scanner_error_card.dart';
import '../widgets/scanner_not_a_receipt_card.dart';
import '../widgets/scanner_permission_card.dart';
import '../widgets/scanner_scanning_card.dart';
import '../widgets/scanner_viewfinder.dart';

class ScannerPage extends StatelessWidget {
  const ScannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ScannerBloc>(),
      child: const _ScannerView(),
    );
  }
}

class _ScannerView extends StatelessWidget {
  const _ScannerView();

  File? _imageFileOf(ScannerState state) => switch (state) {
        ScannerCapturing(:final imageFile) => imageFile,
        ScannerScanning(:final imageFile) => imageFile,
        ScannerError(:final imageFile) => imageFile,
        ScannerNotAReceipt(:final imageFile) => imageFile,
        // Lets the viewfinder keep showing the last successful scan if the
        // user backs out of Review instead of a landing on a dead-end.
        ScannerSuccess(:final receipt) => receipt.imageFile,
        _ => null,
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Scan Receipt'),
        automaticallyImplyLeading: false,
      ),
      body: BlocConsumer<ScannerBloc, ScannerState>(
        listener: (context, state) {
          if (state is ScannerSuccess) {
            context.push(AppRoutes.review, extra: state.receipt);
          }
        },
        builder: (context, state) {
          final imageFile = _imageFileOf(state);
          final isScanning = state is ScannerScanning;
          return Column(
            children: [
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: ScannerViewfinder(imageFile: imageFile),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  0,
                  AppSpacing.xl,
                  AppSpacing.xl,
                ),
                child: switch (state) {
                  ScannerInitial() => ScannerCaptureButtons(
                      onCameraPressed: () => context
                          .read<ScannerBloc>()
                          .add(const CaptureFromCameraRequested()),
                      onGalleryPressed: () => context
                          .read<ScannerBloc>()
                          .add(const PickFromGalleryRequested()),
                    ),
                  ScannerScanning() => const ScannerScanningCard(),
                  ScannerError(:final message, :final imageFile) =>
                    ScannerErrorCard(
                      message: message,
                      onTryAgain: () => imageFile != null
                          ? context
                              .read<ScannerBloc>()
                              .add(ScanReceiptRequested(imageFile))
                          : context
                              .read<ScannerBloc>()
                              .add(const CaptureFromCameraRequested()),
                      onScanDifferentPhoto: () => context
                          .read<ScannerBloc>()
                          .add(const ScannerResetRequested()),
                    ),
                  ScannerNotAReceipt() => ScannerNotAReceiptCard(
                      onTryAgain: () => context
                          .read<ScannerBloc>()
                          .add(const CaptureFromCameraRequested()),
                    ),
                  ScannerPermissionDenied(:final permissionLabel) =>
                    ScannerPermissionCard(permissionLabel: permissionLabel),
                  ScannerSuccess() => ScannerCaptureButtons(
                      onCameraPressed: () => context
                          .read<ScannerBloc>()
                          .add(const CaptureFromCameraRequested()),
                      onGalleryPressed: () => context
                          .read<ScannerBloc>()
                          .add(const PickFromGalleryRequested()),
                    ),
                  _ => const SizedBox.shrink(),
                },
              ),
              if (imageFile != null && state is! ScannerSuccess)
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: ElevatedButton(
                    onPressed: isScanning
                        ? null
                        : () => context
                            .read<ScannerBloc>()
                            .add(ScanReceiptRequested(imageFile)),
                    child: const Text('Extract with AI'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
