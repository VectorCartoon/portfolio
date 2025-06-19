import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:logger/logger.dart';

class FirestoreService {
  var logger = Logger();
  CollectionReference response = FirebaseFirestore.instance.collection(
    'messages',
  );

  Future addResponse(
    final firstName,
    final lastName,
    final email,
    final phoneNumber,
    final message,
  ) async {
    return response
        .add({
          'firstName': firstName,
          'lastName': lastName,
          'email': email,
          'phoneNumber': phoneNumber,
          'message': message,
        })
        .then((value) {
          logger.d("Success");
          return true;
        })
        .catchError((error) {
          logger.d(error);
          return false;
        });
  }
}
