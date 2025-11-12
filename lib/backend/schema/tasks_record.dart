import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TasksRecord extends FirestoreRecord {
  TasksRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "task_id" field.
  int? _taskId;
  int get taskId => _taskId ?? 0;
  bool hasTaskId() => _taskId != null;

  // "task_name" field.
  String? _taskName;
  String get taskName => _taskName ?? '';
  bool hasTaskName() => _taskName != null;

  // "course_id" field.
  String? _courseId;
  String get courseId => _courseId ?? '';
  bool hasCourseId() => _courseId != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _taskId = castToType<int>(snapshotData['task_id']);
    _taskName = snapshotData['task_name'] as String?;
    _courseId = snapshotData['course_id'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('Tasks')
          : FirebaseFirestore.instance.collectionGroup('Tasks');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('Tasks').doc(id);

  static Stream<TasksRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TasksRecord.fromSnapshot(s));

  static Future<TasksRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TasksRecord.fromSnapshot(s));

  static TasksRecord fromSnapshot(DocumentSnapshot snapshot) => TasksRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TasksRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TasksRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TasksRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TasksRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTasksRecordData({
  int? taskId,
  String? taskName,
  String? courseId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'task_id': taskId,
      'task_name': taskName,
      'course_id': courseId,
    }.withoutNulls,
  );

  return firestoreData;
}

class TasksRecordDocumentEquality implements Equality<TasksRecord> {
  const TasksRecordDocumentEquality();

  @override
  bool equals(TasksRecord? e1, TasksRecord? e2) {
    return e1?.taskId == e2?.taskId &&
        e1?.taskName == e2?.taskName &&
        e1?.courseId == e2?.courseId;
  }

  @override
  int hash(TasksRecord? e) =>
      const ListEquality().hash([e?.taskId, e?.taskName, e?.courseId]);

  @override
  bool isValidKey(Object? o) => o is TasksRecord;
}
