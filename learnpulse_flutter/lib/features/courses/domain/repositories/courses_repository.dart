import '../models/course_models.dart';

/// Repository abstraction covering student course discovery/enrollment and
/// teacher course/subject management.
abstract interface class CoursesRepository {
  /// Whether this repository uses local offline demo fixtures instead of live
  /// Serverpod RPC calls.
  bool get isDevelopmentFixture;

  // Student course & enrollment APIs
  Future<List<CourseCatalogItem>> listAvailableCourses();
  Future<List<CourseMasterySnapshot>> getMyCourses();
  Future<CourseDetails> getCourseDetails(String courseId);
  Future<List<CourseSubjectItem>> getCourseSubjects(String courseId);
  Future<CourseEnrollmentRecord> enrollInCourse(String courseId);
  Future<CourseEnrollmentRecord> withdrawFromCourse(String courseId);
  Future<List<CourseEnrollmentRecord>> getMyEnrollments();

  // Teacher course & subject management APIs
  Future<List<TeacherCourseItem>> getTeacherCourses();
  Future<TeacherCourseItem> createCourse(CourseFormInput input);
  Future<TeacherCourseItem> updateCourse(
    String courseId,
    CourseFormInput input,
  );
  Future<TeacherCourseItem> publishCourse(String courseId, bool isPublished);
  Future<CourseSubjectItem> createSubject(
    String courseId,
    SubjectFormInput input,
  );
  Future<CourseSubjectItem> updateSubject(
    String subjectId,
    SubjectFormInput input,
  );
}
