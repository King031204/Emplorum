import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RegisterRecord extends FirestoreRecord {
  RegisterRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "document_type" field.
  String? _documentType;
  String get documentType => _documentType ?? '';
  bool hasDocumentType() => _documentType != null;

  // "email" field.
  DocumentReference? _email;
  DocumentReference? get email => _email;
  bool hasEmail() => _email != null;

  // "display_name" field.
  DocumentReference? _displayName;
  DocumentReference? get displayName => _displayName;
  bool hasDisplayName() => _displayName != null;

  // "uid" field.
  DocumentReference? _uid;
  DocumentReference? get uid => _uid;
  bool hasUid() => _uid != null;

  void _initializeFields() {
    _documentType = snapshotData['document_type'] as String?;
    _email = snapshotData['email'] as DocumentReference?;
    _displayName = snapshotData['display_name'] as DocumentReference?;
    _uid = snapshotData['uid'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Register');

  static Stream<RegisterRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RegisterRecord.fromSnapshot(s));

  static Future<RegisterRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RegisterRecord.fromSnapshot(s));

  static RegisterRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RegisterRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RegisterRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RegisterRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RegisterRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RegisterRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRegisterRecordData({
  String? documentType,
  DocumentReference? email,
  DocumentReference? displayName,
  DocumentReference? uid,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'document_type': documentType,
      'email': email,
      'display_name': displayName,
      'uid': uid,
    }.withoutNulls,
  );

  return firestoreData;
}

class RegisterRecordDocumentEquality implements Equality<RegisterRecord> {
  const RegisterRecordDocumentEquality();

  @override
  bool equals(RegisterRecord? e1, RegisterRecord? e2) {
    return e1?.documentType == e2?.documentType &&
        e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.uid == e2?.uid;
  }

  @override
  int hash(RegisterRecord? e) => const ListEquality()
      .hash([e?.documentType, e?.email, e?.displayName, e?.uid]);

  @override
  bool isValidKey(Object? o) => o is RegisterRecord;
}
