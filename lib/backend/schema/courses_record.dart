import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CoursesRecord extends FirestoreRecord {
  CoursesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "course_id" field.
  int? _courseId;
  int get courseId => _courseId ?? 0;
  bool hasCourseId() => _courseId != null;

  // "course_name" field.
  String? _courseName;
  String get courseName => _courseName ?? '';
  bool hasCourseName() => _courseName != null;

  // "classes" field.
  String? _classes;
  String get classes => _classes ?? '';
  bool hasClasses() => _classes != null;

  // "lessons" field.
  String? _lessons;
  String get lessons => _lessons ?? '';
  bool hasLessons() => _lessons != null;

  void _initializeFields() {
    _courseId = castToType<int>(snapshotData['course_id']);
    _courseName = snapshotData['course_name'] as String?;
    _classes = snapshotData['classes'] as String?;
    _lessons = snapshotData['lessons'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Courses');

  static Stream<CoursesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CoursesRecord.fromSnapshot(s));

  static Future<CoursesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CoursesRecord.fromSnapshot(s));

  static CoursesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CoursesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CoursesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CoursesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CoursesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CoursesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCoursesRecordData({
  int? courseId,
  String? courseName,
  String? classes,
  String? lessons,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'course_id': courseId,
      'course_name': courseName,
      'classes': classes,
      'lessons': lessons,
    }.withoutNulls,
  );

  return firestoreData;
}

class CoursesRecordDocumentEquality implements Equality<CoursesRecord> {
  const CoursesRecordDocumentEquality();

  @override
  bool equals(CoursesRecord? e1, CoursesRecord? e2) {
    return e1?.courseId == e2?.courseId &&
        e1?.courseName == e2?.courseName &&
        e1?.classes == e2?.classes &&
        e1?.lessons == e2?.lessons;
  }

  @override
  int hash(CoursesRecord? e) => const ListEquality()
      .hash([e?.courseId, e?.courseName, e?.classes, e?.lessons]);

  @override
  bool isValidKey(Object? o) => o is CoursesRecord;
}
