
// Imports Firebase Authentication
import 'package:firebase_auth/firebase_auth.dart';

// Handles anonymous authentication
class AuthService {

  // Creates an instance of Firebase Authentication
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Returns the current user
  User? get currentUser {
    return _auth.currentUser;
  }

  // Creates an anonymous user session
  Future<void> signInAnonymously() async {

    // Creates a session only if one does not already exist
    if (_auth.currentUser == null) {
      await _auth.signInAnonymously();
    }
  }
}
