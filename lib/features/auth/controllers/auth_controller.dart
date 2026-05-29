import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_platform_interface/firebase_auth_platform_interface.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/user_model.dart';
import '../../../app/routes/app_routes.dart';

import 'package:google_sign_in/google_sign_in.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  // TODO: Replace with your actual Web Client ID from Google Cloud Console
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    clientId: kIsWeb ? 'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com' : null,
  );

  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  final RxBool isLoggedIn = false.obs;
  final RxBool isLoading = false.obs;
  String? verificationId;

  // Web-only: holds the ConfirmationResult from signInWithPhoneNumber
  ConfirmationResult? _webConfirmationResult;

  @override
  void onInit() {
    super.onInit();
    _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  Future<void> _onAuthStateChanged(User? firebaseUser) async {
    final prefs = await SharedPreferences.getInstance();
    if (firebaseUser == null) {
      isLoggedIn.value = false;
      currentUser.value = null;
      await prefs.setBool(AppConstants.keyLoggedIn, false);
    } else {
      isLoggedIn.value = true;
      await prefs.setBool(AppConstants.keyLoggedIn, true);
      await _fetchUserData(firebaseUser.uid);
    }
  }

  Future<void> _fetchUserData(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists && doc.data() != null) {
        currentUser.value = UserModel.fromJson(doc.data()!, doc.id);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load user profile data');
    }
  }

  Future<void> updateUserProfile({
    String? name,
    String? email,
    String? phone,
    String? bio,
    String? avatar,
  }) async {
    final user = currentUser.value;
    if (user != null) {
      try {
        isLoading.value = true;
        Map<String, dynamic> updates = {};
        if (name != null) {
          user.name = name;
          updates['name'] = name;
        }
        if (email != null) {
          user.email = email;
          updates['email'] = email;
        }
        if (phone != null) {
          user.phone = phone;
          updates['phone'] = phone;
        }
        if (bio != null) {
          user.bio = bio;
          updates['bio'] = bio;
        }
        if (avatar != null) {
          user.avatar = avatar;
          updates['avatar'] = avatar;
        }

        await _firestore.collection('users').doc(user.id).update(updates);
        currentUser.refresh();
      } catch (e) {
        Get.snackbar('Error', 'Failed to update profile: ${e.toString()}');
      } finally {
        isLoading.value = false;
      }
    }
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      // _onAuthStateChanged will handle fetching the user, but we can await it here to ensure data is ready
      await _fetchUserData(_auth.currentUser!.uid);
      Get.offAllNamed(AppRoutes.loginSuccess);
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Login Failed', e.message ?? 'An error occurred');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register(String name, String email, String password) async {
    try {
      isLoading.value = true;
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;
      final newUser = UserModel(
        id: uid,
        name: name,
        email: email,
      );

      // Save user profile details to Firestore
      try {
        await _firestore.collection('users').doc(uid).set(newUser.toJson());
      } catch (e) {
        // If Firestore fails but Auth succeeded, we still want to redirect to login
        // but warn the user that their profile data might be missing.
        Get.snackbar('Profile Warning', 'Account created, but failed to save profile details. You can update them later.');
      }
      
      // Sign out the automatically logged-in user so they have to manually login as requested
      await _auth.signOut();
      currentUser.value = null;
      isLoggedIn.value = false;

      Get.offAllNamed(AppRoutes.login);
      Get.snackbar('Success', 'Account created successfully. Please log in.');
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Registration Failed', e.message ?? 'An error occurred');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendPasswordReset(String email) async {
    try {
      isLoading.value = true;
      await _auth.sendPasswordResetEmail(email: email);
      Get.snackbar('Email Sent', 'Check your inbox for password reset instructions');
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Error', e.message ?? 'Failed to send reset email');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      await _auth.signOut();
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      Get.snackbar('Error', 'Failed to logout');
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      
      // Trigger the authentication flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
      if (googleUser == null) {
        isLoading.value = false;
        return; // The user canceled the sign-in
      }

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // Create a new credential
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Once signed in, return the UserCredential
      UserCredential userCredential = await _auth.signInWithCredential(credential);
      
      // Check if this is a new user
      if (userCredential.additionalUserInfo?.isNewUser == true) {
        final uid = userCredential.user!.uid;
        final newUser = UserModel(
          id: uid,
          name: userCredential.user!.displayName ?? 'Google User',
          email: userCredential.user!.email ?? '',
          avatar: userCredential.user!.photoURL ?? '',
        );

        // Save user profile details to Firestore
        await _firestore.collection('users').doc(uid).set(newUser.toJson());
      }

      await _fetchUserData(userCredential.user!.uid);
      Get.offAllNamed(AppRoutes.loginSuccess);

    } on FirebaseAuthException catch (e) {
      Get.snackbar('Google Login Failed', e.message ?? 'An error occurred');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendPhoneOtp(String phoneNumber) async {
    try {
      isLoading.value = true;

      if (kIsWeb) {
        // ── Flutter WEB: invisible reCAPTCHA (no container = auto invisible) ──
        // Get the platform-level FirebaseAuthPlatform instance (required by RecaptchaVerifier)
        final authPlatform = FirebaseAuthPlatform.instanceFor(
          app: _auth.app,
          pluginConstants: const {},
        );

        final recaptchaVerifier = RecaptchaVerifier(
          auth: authPlatform,
          // No container → Firebase auto-creates an invisible reCAPTCHA element
          onSuccess: () => debugPrint('reCAPTCHA verified ✅'),
          onError: (FirebaseAuthException e) {
            isLoading.value = false;
            Get.snackbar('reCAPTCHA Error', e.message ?? 'Verification failed');
          },
          onExpired: () {
            isLoading.value = false;
            Get.snackbar('reCAPTCHA Expired', 'Please try again');
          },
        );

        _webConfirmationResult = await _auth.signInWithPhoneNumber(
          phoneNumber,
          recaptchaVerifier,
        );

        isLoading.value = false;
        Get.toNamed(AppRoutes.otpVerification);

      } else if (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS) {
        // ── Android / iOS: use verifyPhoneNumber ──
        await _auth.verifyPhoneNumber(
          phoneNumber: phoneNumber,
          verificationCompleted: (PhoneAuthCredential credential) async {
            try {
              final userCredential =
                  await _auth.signInWithCredential(credential);
              await handlePhoneUserLogin(userCredential);
            } catch (e) {
              Get.snackbar('Error', 'Auto-verification failed: ${e.toString()}');
            }
          },
          verificationFailed: (FirebaseAuthException e) {
            isLoading.value = false;
            Get.snackbar(
                'Verification Failed', e.message ?? 'Unknown error occurred');
          },
          codeSent: (String verId, int? resendToken) {
            isLoading.value = false;
            verificationId = verId;
            Get.toNamed(AppRoutes.otpVerification);
          },
          codeAutoRetrievalTimeout: (String verId) {
            verificationId = verId;
          },
        );

      } else {
        // ── Windows / Linux / macOS: Phone auth not supported ──
        isLoading.value = false;
        Get.snackbar(
          'Not Supported',
          'Phone sign-in is only supported on Web, Android, and iOS.',
          duration: const Duration(seconds: 4),
        );
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar('Error', 'Failed to send OTP: ${e.toString()}');
    }
  }

  Future<void> verifyOtpAndLogin(String smsCode) async {
    try {
      isLoading.value = true;

      if (kIsWeb) {
        // ── Flutter WEB: confirm with the ConfirmationResult ──
        if (_webConfirmationResult == null) {
          Get.snackbar('Error', 'Session expired. Please request the code again.');
          isLoading.value = false;
          return;
        }
        final UserCredential userCredential =
            await _webConfirmationResult!.confirm(smsCode);
        await handlePhoneUserLogin(userCredential);
      } else {
        // ── Android / iOS: use PhoneAuthCredential ──
        if (verificationId == null) {
          Get.snackbar('Error', 'Verification ID is missing. Try sending OTP again.');
          isLoading.value = false;
          return;
        }
        final PhoneAuthCredential credential = PhoneAuthProvider.credential(
          verificationId: verificationId!,
          smsCode: smsCode,
        );
        final UserCredential userCredential =
            await _auth.signInWithCredential(credential);
        await handlePhoneUserLogin(userCredential);
      }
    } on FirebaseAuthException {
      Get.snackbar('Verification Failed', 'Invalid OTP code. Please try again.');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> handlePhoneUserLogin(UserCredential userCredential) async {
    if (userCredential.additionalUserInfo?.isNewUser == true) {
      final uid = userCredential.user!.uid;
      final newUser = UserModel(
        id: uid,
        name: 'User ${uid.substring(0, 5)}',
        email: '',
        phone: userCredential.user!.phoneNumber ?? '',
      );

      await _firestore.collection('users').doc(uid).set(newUser.toJson());
    }

    await _fetchUserData(userCredential.user!.uid);
    Get.offAllNamed(AppRoutes.loginSuccess);
  }
}
