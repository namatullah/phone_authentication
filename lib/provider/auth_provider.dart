import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase/models/user_model.dart';
import 'package:flutter_firebase/screens/otp_screen.dart';
import 'package:flutter_firebase/utils/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isSignedIn = false;
  bool get isSignedIn => _isSignedIn;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isSendingOtp = false;
  bool get isSendingOtp => _isSendingOtp;

  bool _isVerifyingOtp = false;
  bool get isVerifyingOtp => _isVerifyingOtp;

  String? _uid;
  String get uid => _uid!;

  UserModel? _userModel;
  UserModel get userModel => _userModel!;

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  AuthProvider() {
    checkSignIn();
  }

  void checkSignIn() async {
    final SharedPreferences s = await SharedPreferences.getInstance();
    _isSignedIn = s.getBool("is_signedin") ?? false;
    notifyListeners();
  }

  Future setSignIn() async {
    final SharedPreferences s = await SharedPreferences.getInstance();
    s.setBool("is_signedin", true);
    _isSignedIn = true;
    notifyListeners();
  }

  Future<void> signInWithPhone(BuildContext context, String phoneNumber) async {
    try {
      _isSendingOtp = true;
      notifyListeners();

      await _firebaseAuth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential phoneAuthCredential) async {
          await _firebaseAuth.signInWithCredential(phoneAuthCredential);
        },
        verificationFailed: (FirebaseAuthException e) {
          _isSendingOtp = false;
          notifyListeners();

          showSnackbar(context, e.message.toString());
        },
        codeSent: (String verificationId, int? resendToken) {
          _isSendingOtp = false;
          notifyListeners();

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OtpScreen(verificationId: verificationId),
            ),
          );
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          _isSendingOtp = false;
          notifyListeners();
        },
      );
    } on FirebaseAuthException catch (e) {
      _isSendingOtp = false;
      notifyListeners();

      showSnackbar(context, e.message.toString());
    }
  }

  Future<void> verifyOtp({
    required BuildContext context,
    required String verificationId,
    required String userOtp,
    required Function onSuccess,
  }) async {
    try {
      _isVerifyingOtp = true;
      notifyListeners();

      PhoneAuthCredential creds = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: userOtp,
      );

      User? user = (await _firebaseAuth.signInWithCredential(creds)).user;

      if (user != null) {
        _uid = user.uid;

        onSuccess();
      }

      _isVerifyingOtp = false;
      notifyListeners();
    } on FirebaseAuthException catch (e) {
      _isVerifyingOtp = false;
      notifyListeners();
      showSnackbar(context, e.message.toString());
    }
  }

  Future<bool> checkExistingUser() async {
    DocumentSnapshot snapshot = await _firebaseFirestore
        .collection("users")
        .doc(_uid)
        .get();

    if (snapshot.exists) {
      print("USER EXISTS");
      return true;
    } else {
      print("NEW USER");
      return false;
    }
  }

  Future<void> saveUserDataToFirebase({
    required BuildContext context,
    required UserModel userModel,
    required Function onSuccess,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      // current firebase user
      User? user = _firebaseAuth.currentUser;

      if (user != null) {
        // update user model data
        userModel.uid = user.uid;
        userModel.phoneNumber = user.phoneNumber ?? "";
        userModel.createdAt = DateTime.now().millisecondsSinceEpoch.toString();

        // save data to firestore
        await _firebaseFirestore
            .collection("users")
            .doc(user.uid)
            .set(userModel.toMap());

        // save data locally
        _userModel = userModel;

        // save signed in status
        SharedPreferences s = await SharedPreferences.getInstance();
        await s.setBool("is_signedin", true);

        _isSignedIn = true;

        _isLoading = false;
        notifyListeners();

        onSuccess();
      }
    } on FirebaseAuthException catch (e) {
      showSnackbar(context, e.message.toString());

      _isLoading = false;
      notifyListeners();
    }
  }

  Future getDataFromFirestore() async {
    await _firebaseFirestore
        .collection("users")
        .doc(_firebaseAuth.currentUser!.uid)
        .get()
        .then((DocumentSnapshot snapshot) {
          _userModel = UserModel(
            name: snapshot['name'],
            email: snapshot['email'],
            bio: snapshot['bio'],
            createdAt: snapshot['createdAt'],
            phoneNumber: snapshot['phoneNumber'],
            uid: snapshot['uid'],
          );
          _uid = userModel.uid;
        });
  }

  Future saveUserDataToSP() async {
    SharedPreferences s = await SharedPreferences.getInstance();
    await s.setString("user_model", jsonEncode(userModel.toMap()));
  }

  Future getDataFromSP() async {
    SharedPreferences s = await SharedPreferences.getInstance();
    String data = s.getString("user_model") ?? '';
    _userModel = UserModel.fromMap(jsonDecode(data));
    _uid = _userModel!.uid;
    notifyListeners();
  }

  Future userSignOut() async {
    SharedPreferences s = await SharedPreferences.getInstance();
    await _firebaseAuth.signOut();
    _isSignedIn = false;
    notifyListeners();
    s.clear();
  }
}
