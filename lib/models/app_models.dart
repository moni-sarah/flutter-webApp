/// App Models for Kamalingo Admin Panel

enum UserRole {
  owner,
  creator,
  editor,
  reviewer,
}

enum CourseStatus {
  draft,
  published,
  archived,
}

class User {
  final String id;
  final String email;
  final String name;
  final UserRole role;
  final String? avatarUrl;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.avatarUrl,
  });
}

class Course {
  final String id;
  final String name;
  final String description;
  final String languagePair; // e.g., "lingala-french"
  final CourseStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String createdBy;
  final List<Level> levels;

  Course({
    required this.id,
    required this.name,
    required this.description,
    required this.languagePair,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    this.levels = const [],
  });
}

class Level {
  final String id;
  final String courseId;
  final int levelNumber; // 1-6
  final String name;
  final String description;
  final List<Category> categories;

  Level({
    required this.id,
    required this.courseId,
    required this.levelNumber,
    required this.name,
    required this.description,
    this.categories = const [],
  });
}

class Category {
  final String id;
  final String levelId;
  final int categoryNumber; // 1-12
  final String name;
  final String description;
  final List<Lesson> lessons;
  final List<Quiz> quizzes;

  Category({
    required this.id,
    required this.levelId,
    required this.categoryNumber,
    required this.name,
    required this.description,
    this.lessons = const [],
    this.quizzes = const [],
  });
}

class Lesson {
  final String id;
  final String categoryId;
  final int lessonNumber;
  final String title;
  final LessonContent content;

  Lesson({
    required this.id,
    required this.categoryId,
    required this.lessonNumber,
    required this.title,
    required this.content,
  });
}

class LessonContent {
  final String text;
  final String? audioUrl;
  final String? imageUrl;
  final String translation;

  LessonContent({
    required this.text,
    this.audioUrl,
    this.imageUrl,
    required this.translation,
  });
}

class Quiz {
  final String id;
  final String? lessonId;
  final String categoryId;
  final List<Question> questions;

  Quiz({
    required this.id,
    this.lessonId,
    required this.categoryId,
    required this.questions,
  });
}

enum QuestionType {
  mcq,    // Multiple choice
  audio,  // Audio identification
  image,  // Image matching
}

class Question {
  final String id;
  final QuestionType type;
  final String question;
  final List<String> options;
  final int correctAnswer;
  final String? audioUrl;
  final String? imageUrl;

  Question({
    required this.id,
    required this.type,
    required this.question,
    required this.options,
    required this.correctAnswer,
    this.audioUrl,
    this.imageUrl,
  });
}

class MediaFile {
  final String id;
  final String fileName;
  final String fileType; // "audio" or "image"
  final String filePath;
  final int fileSize;
  final int? duration; // For audio files
  final String languageTag;
  final String uploadedBy;
  final DateTime uploadedAt;
  final String? courseId;
  final String? levelId;
  final String? categoryId;

  MediaFile({
    required this.id,
    required this.fileName,
    required this.fileType,
    required this.filePath,
    required this.fileSize,
    this.duration,
    required this.languageTag,
    required this.uploadedBy,
    required this.uploadedAt,
    this.courseId,
    this.levelId,
    this.categoryId,
  });
}

