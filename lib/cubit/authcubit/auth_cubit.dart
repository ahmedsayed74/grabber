import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  /// ======================
  /// Login with Email & Password
  /// ======================
  Future<void> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      emit(AuthLoading());

      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = userCredential.user;

      if (user == null) {
        emit(AuthFailure("فشل تسجيل الدخول"));
        return;
      }

      emit(
        AuthSuccess(
          uid: user.uid,
          email: user.email,
          name: user.displayName,
          imageUrl: user.photoURL,
        ),
      );
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(_firebaseError(e)));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  /// ======================
  /// Register with Email & Password
  /// ======================
  Future<void> registerWithEmail({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      emit(AuthLoading());

      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = userCredential.user;

      if (user == null) {
        emit(AuthFailure("فشل إنشاء الحساب"));
        return;
      }

      if (name != null && name.isNotEmpty) {
        await user.updateDisplayName(name);
      }

      emit(
        AuthSuccess(
          uid: user.uid,
          email: user.email,
          name: user.displayName,
          imageUrl: user.photoURL,
        ),
      );
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(_firebaseError(e)));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  /// ======================
  /// Login with Google
  /// ======================
  Future<void> signInWithGoogle() async {
    try {
      emit(AuthLoading());

      final googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        emit(AuthFailure("تم إلغاء تسجيل الدخول"));
        return;
      }

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);

      final user = userCredential.user;

      if (user == null) {
        emit(AuthFailure("فشل تسجيل الدخول"));
        return;
      }

      emit(
        AuthSuccess(
          uid: user.uid,
          email: user.email,
          name: user.displayName,
          imageUrl: user.photoURL,
        ),
      );
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  /// ======================
  /// Forget / Reset Password
  /// ======================
  Future<void> resetPassword({required String email}) async {
    try {
      emit(AuthLoading());

      await _auth.sendPasswordResetEmail(email: email);

      emit(
        ResetPasswordSuccess("تم إرسال رابط إعادة تعيين كلمة السر على الإيميل"),
      );
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(_firebaseError(e)));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  /// ======================
  /// Check Auth
  /// ======================
  void checkAuth() {
    final user = _auth.currentUser;

    if (user != null) {
      emit(
        AuthSuccess(
          uid: user.uid,
          email: user.email,
          name: user.displayName,
          imageUrl: user.photoURL,
        ),
      );
    } else {
      emit(AuthLoggedOut());
    }
  }

  /// ======================
  /// Logout
  /// ======================
  Future<void> signOut() async {
    try {
    await _auth.signOut();          // Firebase sign out
    await _googleSignIn.signOut();  // Google sign out
    emit(AuthLoggedOut());
  } catch (e) {
    emit(AuthFailure(e.toString())); 
  }


  }

  /// ======================
  /// Firebase Errors
  /// ======================
  String _firebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'الحساب غير موجود';
      case 'wrong-password':
        return 'كلمة السر غير صحيحة';
      case 'email-already-in-use':
        return 'الإيميل مستخدم بالفعل';
      case 'weak-password':
        return 'كلمة السر ضعيفة';
      case 'invalid-email':
        return 'الإيميل غير صالح';
      default:
        return e.message ?? 'حدث خطأ غير متوقع';
    }
  }
}
