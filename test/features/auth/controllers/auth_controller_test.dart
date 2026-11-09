// QRation — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../support/fake_firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mocktail/mocktail.dart';
import 'package:qration/core/routes/app_routes.dart';
import 'package:qration/features/auth/controllers/auth_controller.dart';
import 'package:qration/features/auth/services/session_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockGoogleSignIn extends Mock implements GoogleSignIn {}

class MockGoogleSignInAccount extends Mock implements GoogleSignInAccount {}

/// Firebase Auth rejecting every email operation with [code].
class _RejectingAuth extends FakeFirebaseAuth {
  _RejectingAuth(this.code);

  final String code;

  @override
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) =>
      throw FirebaseAuthException(code: code);

  @override
  Future<UserCredential> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) =>
      throw FirebaseAuthException(code: code);

  @override
  Future<void> sendPasswordResetEmail({
    required String email,
    ActionCodeSettings? actionCodeSettings,
  }) =>
      throw FirebaseAuthException(code: code);
}

void main() {
  // Error paths look up the app context for the toast through a GlobalKey.
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeFirebaseFirestore firestore;
  late FakeFirebaseAuth auth;
  late MockGoogleSignIn googleSignIn;
  late SessionStore session;
  late List<String> routes;
  late int backCalls;

  const email = 'mario@example.com';

  AuthController createController({
    FakeUser? user,
    bool signedIn = false,
    String? authError,
  }) {
    auth = authError != null
        ? _RejectingAuth(authError)
        : FakeFirebaseAuth(
            signedIn: signedIn,
            mockUser: user ?? FakeUser(uid: 'uid-1', email: email),
          );
    return AuthController(
      auth: auth,
      firestore: firestore,
      googleSignIn: googleSignIn,
      session: session,
      navigateTo: routes.add,
      navigateBack: () => backCalls++,
    );
  }

  Future<void> registerUserDoc(String uid, String userEmail) {
    return firestore.collection('users').doc(uid).set({
      'userEmail': userEmail,
      'userName': 'Mario',
    });
  }

  setUp(() {
    Get.testMode = true;
    SharedPreferences.setMockInitialValues({});
    firestore = FakeFirebaseFirestore();
    googleSignIn = MockGoogleSignIn();
    when(() => googleSignIn.initialize()).thenAnswer((_) async {});
    session = SessionStore();
    routes = [];
    backCalls = 0;
  });

  group('login', () {
    test('unknown email is rejected without navigating', () async {
      final controller = createController(authError: 'user-not-found');
      controller.emailController.text = email;
      controller.passwordController.text = 'secret';

      await controller.submitLogin();

      expect(routes, isEmpty);
      expect(controller.lastError.toString(), contains('email_not_found'));
      expect(controller.isLoading.value, isFalse);
    });

    test('registered email logs in, remembers and clears the form', () async {
      await registerUserDoc('uid-1', email);
      final controller = createController();
      controller.emailController.text = email;
      controller.passwordController.text = 'secret';
      controller.rememberMe.value = true;

      await controller.submitLogin();

      expect(routes, [AppRoutes.home]);
      expect(await session.rememberedUserId(), 'uid-1');
      expect(controller.emailController.text, isEmpty);
      expect(controller.passwordController.text, isEmpty);
      expect(controller.rememberMe.value, isFalse);
    });

    test('without "remember me" no session is saved', () async {
      await registerUserDoc('uid-1', email);
      final controller = createController();
      controller.emailController.text = email;
      controller.passwordController.text = 'secret';

      await controller.submitLogin();

      expect(routes, [AppRoutes.home]);
      expect(await session.rememberedUserId(), isNull);
    });
  });

  group('google sign-in', () {
    void signInAs(String idToken) {
      final account = MockGoogleSignInAccount();
      when(() => googleSignIn.authenticate()).thenAnswer((_) async => account);
      when(() => account.authentication)
          .thenReturn(GoogleSignInAuthentication(idToken: idToken));
    }

    test('cancelled picker does nothing', () async {
      when(() => googleSignIn.authenticate()).thenThrow(
        const GoogleSignInException(code: GoogleSignInExceptionCode.canceled),
      );
      final controller = createController();

      await controller.loginWithGoogle();

      expect(routes, isEmpty);
      expect(controller.lastError, isNull);
      expect(controller.isLoading.value, isFalse);
    });

    test('other sign-in failures are reported', () async {
      when(() => googleSignIn.authenticate()).thenThrow(
        const GoogleSignInException(
          code: GoogleSignInExceptionCode.clientConfigurationError,
        ),
      );
      final controller = createController();

      await controller.loginWithGoogle();

      expect(routes, isEmpty);
      expect(controller.lastError, isA<GoogleSignInException>());
      expect(controller.isLoading.value, isFalse);
    });

    test('creates the profile once and always remembers the session', () async {
      signInAs('id');
      final controller = createController(
        user: FakeUser(uid: 'g-1', email: 'g@example.com', displayName: 'G'),
      );

      await controller.loginWithGoogle();

      expect(routes, [AppRoutes.home]);
      expect(await session.rememberedUserId(), 'g-1');
      final doc = await firestore.collection('users').doc('g-1').get();
      expect(doc.data()?['userEmail'], 'g@example.com');
    });

    test('initializes the plugin only once', () async {
      signInAs('id');
      final controller = createController(
        user: FakeUser(uid: 'g-1', email: 'g@example.com'),
      );

      await controller.loginWithGoogle();
      await controller.loginWithGoogle();

      verify(() => googleSignIn.initialize()).called(1);
      verify(() => googleSignIn.authenticate()).called(2);
    });
  });

  group('signup', () {
    test('already registered email is rejected', () async {
      final controller = createController(authError: 'email-already-in-use');
      controller.emailController.text = email;
      controller.passwordController.text = 'secret';

      await controller.submitSignup();

      expect(routes, isEmpty);
      expect(
        controller.lastError.toString(),
        contains('email_already_register'),
      );
    });

    test('new email creates the profile and remembers the session', () async {
      final controller = createController();
      controller.nameController.text = 'Mario';
      controller.emailController.text = 'new@example.com';
      controller.passwordController.text = 'secret';

      await controller.submitSignup();

      expect(routes, [AppRoutes.home]);
      final users = await firestore
          .collection('users')
          .where('userEmail', isEqualTo: 'new@example.com')
          .get();
      expect(users.docs.single.data()['userName'], 'Mario');
      expect(await session.rememberedUserId(), users.docs.single.id);
      expect(controller.nameController.text, isEmpty);
    });
  });

  group('reset password', () {
    test('unknown email is rejected', () async {
      final controller = createController(authError: 'user-not-found');
      controller.emailController.text = email;

      await controller.submitResetPassword();

      expect(backCalls, 0);
      expect(controller.lastError.toString(), contains('email_not_found'));
    });

    test('registered email sends the reset and goes back', () async {
      await registerUserDoc('uid-1', email);
      final controller = createController();
      controller.emailController.text = email;

      await controller.submitResetPassword();

      expect(backCalls, 1);
      expect(controller.emailController.text, isEmpty);
    });
  });

  test('logout signs out, forgets the session and goes to welcome', () async {
    when(() => googleSignIn.signOut()).thenAnswer((_) async {});
    await session.save('uid-1');
    final controller = createController(signedIn: true);
    controller.emailController.text = email;

    await controller.logout();

    expect(auth.currentUser, isNull);
    expect(await session.rememberedUserId(), isNull);
    expect(controller.emailController.text, isEmpty);
    expect(routes, [AppRoutes.welcome]);
    verify(() => googleSignIn.signOut()).called(1);
  });

  group('deleteAccount', () {
    late CollectionReference<Map<String, dynamic>> codes;

    setUp(() async {
      when(() => googleSignIn.signOut()).thenAnswer((_) async {});
      await registerUserDoc('uid-1', email);
      codes = firestore.collection('users').doc('uid-1').collection('codes');
      await codes.add({'rawValue': 'a'});
      await codes.add({'rawValue': 'b'});
    });

    Future<bool> profileExists() async =>
        (await firestore.collection('users').doc('uid-1').get()).exists;

    test('re-authenticates with the password, then deletes everything',
        () async {
      final user = FakeUser(uid: 'uid-1', email: email);
      final controller = createController(user: user, signedIn: true);

      expect(controller.signedInWithPassword, isTrue);
      expect(await controller.deleteAccount(password: 'secret'), isTrue);

      expect(user.reauthCredential, isA<EmailAuthCredential>());
      expect((await codes.get()).docs, isEmpty);
      expect(await profileExists(), isFalse);
      expect(user.deleted, isTrue);
      expect(routes, [AppRoutes.welcome]);
    });

    test('wrong password deletes nothing', () async {
      final user = FakeUser(
        uid: 'uid-1',
        email: email,
        reauthError: FirebaseAuthException(code: 'invalid-credential'),
      );
      final controller = createController(user: user, signedIn: true);

      await expectLater(
        controller.deleteAccount(password: 'wrong'),
        throwsA(isA<FirebaseAuthException>()),
      );

      expect((await codes.get()).docs, hasLength(2));
      expect(await profileExists(), isTrue);
      expect(user.deleted, isFalse);
      expect(routes, isEmpty);
    });

    test('Google accounts re-authenticate through the account picker',
        () async {
      final account = MockGoogleSignInAccount();
      when(() => googleSignIn.authenticate()).thenAnswer((_) async => account);
      when(() => account.authentication)
          .thenReturn(const GoogleSignInAuthentication(idToken: 'id'));
      final user = FakeUser(
        uid: 'uid-1',
        email: email,
        providerIds: const ['google.com'],
      );
      final controller = createController(user: user, signedIn: true);

      expect(controller.signedInWithPassword, isFalse);
      expect(await controller.deleteAccount(), isTrue);

      expect(user.reauthCredential, isA<OAuthCredential>());
      expect(user.deleted, isTrue);
    });

    test('closing the Google picker deletes nothing', () async {
      when(() => googleSignIn.authenticate()).thenThrow(
        const GoogleSignInException(code: GoogleSignInExceptionCode.canceled),
      );
      final user = FakeUser(
        uid: 'uid-1',
        email: email,
        providerIds: const ['google.com'],
      );
      final controller = createController(user: user, signedIn: true);

      expect(await controller.deleteAccount(), isFalse);

      expect((await codes.get()).docs, hasLength(2));
      expect(user.deleted, isFalse);
      expect(routes, isEmpty);
    });
  });

  test('getUserDetails reads the profile of the signed-in user', () async {
    await registerUserDoc('uid-1', email);
    final controller = createController(signedIn: true);

    final user = await controller.getUserDetails();

    expect(user?.userEmail, email);
    expect(user?.userName, 'Mario');
  });
}
