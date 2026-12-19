import 'dart:io';

import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/cache_busting.dart';
import 'src/generated/serverpod.dart';
import 'src/web/routes/app_config_route.dart';

// Deliberately development/test only. Production uses Serverpod Cloud email
// and the normal random verification-code generators below are not overridden.
const _developmentOtp = '000000';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod. The generated Serverpod class is already connected
  // with your project's generated code.
  final pod = Serverpod(args);

  // Initialize authentication services for the server.
  // Token managers will be used to validate and issue authentication keys,
  // and the identity providers will be the authentication options available for users.
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      // Use JWT for authentication keys towards the server.
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      if (pod.runMode == 'development' || pod.runMode == 'test')
        EmailIdpConfigFromPasswords(
          // Development/test deliberately do not send mail. Serverpod still
          // enforces expiry and attempt limits. A fixed local-only code makes
          // verification possible when no mail provider is configured.
          // Never use these callbacks outside local/test run modes.
          otpLoginVerificationCodeGenerator: () => _developmentOtp,
          registrationVerificationCodeGenerator: () => _developmentOtp,
          passwordResetVerificationCodeGenerator: () => _developmentOtp,
          sendOtpLoginVerificationCode:
              (
                session, {
                required email,
                required otpLoginRequestId,
                required verificationCode,
                required transaction,
              }) {
                session.log(
                  'DEV ONLY OTP — login email=$email code=$verificationCode '
                  '(valid for 15 minutes)',
                );
              },
          sendRegistrationVerificationCode:
              (
                session, {
                required email,
                required accountRequestId,
                required verificationCode,
                required transaction,
              }) {
                session.log(
                  'DEV ONLY OTP — registration email=$email code=$verificationCode '
                  '(valid for 15 minutes)',
                );
              },
          sendPasswordResetVerificationCode:
              (
                session, {
                required email,
                required passwordResetRequestId,
                required verificationCode,
                required transaction,
              }) {
                session.log(
                  'DEV ONLY OTP — password-reset email=$email code=$verificationCode '
                  '(valid for 15 minutes)',
                );
              },
        )
      else
        // Staging and production use Serverpod Cloud email delivery. Custom
        // production email providers should be configured with deployment
        // secrets, never with development callbacks.
        ServerpodCloudEmailIdpConfig(
          appDisplayName: 'LinQ SmartMatch',
        ),
    ],
  );

  // Serve all files in the web/static relative directory under /web.
  // These are used by the default web page.
  pod.webServer.addRoute(
    StaticRoute.withCacheBusting(cacheBustingConfig),
    cacheBustingConfig.mountPrefix,
  );

  // Setup the app config route.
  // We build this configuration based on the servers api url and serve it to
  // the flutter app.
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/assets/assets/config.json',
  );

  // Checks if the flutter web app has been built and serves it if it has.
  final appDir = Directory(Uri(path: 'web/app').toFilePath());
  if (appDir.existsSync()) {
    // Serve the flutter web app under /.
    pod.webServer.addRoute(
      FlutterRoute(
        appDir,
        // If building the Flutter app with WASM, set the below parameter to
        // true and add the --wasm flag to the flutter build command.
        enableWasmHeaders: false,
      ),
      '/',
    );
  } else {
    // If the flutter web app has not been built, serve the build app page.
    final defaultRoute = StaticRoute.file(
      File(
        Uri(path: 'web/pages/build_flutter_app.html').toFilePath(),
      ),
    );

    pod.webServer.addMiddleware(
      FallbackMiddleware(
        fallback: defaultRoute,
        on: (response) => response.statusCode == 404,
      ).call,
      '/',
    );

    pod.webServer.addRoute(
      defaultRoute,
      '/**',
    );
  }

  // Configure cloud storage.
  // This setup works with Serverpod Cloud without extra configuration.
  // If you want to use a custom provider for cloud storage, replace these
  // with your preferred provider.
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  // Start the server.
  await pod.start();
}
