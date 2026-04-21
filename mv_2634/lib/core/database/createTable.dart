import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

const String tableAnimals = 'animals';
const String columnAnimalId = 'id';
const String columnName = 'name';
const String columnSex = 'sex';
const String columnImageUrl = 'imageUrl';
const String columnType = 'type';
const String columnBreed = 'breed';
const String columnDateOfBirth = 'dateOfBirth';
const String columnWeight = 'weight';
const String columnAllergies = 'allergies';
const String columnCreatedAt = 'createdAt';

const String tableAnimalTodoTasks = 'animal_todo_tasks';
const String columnTaskId = 'id';
const String columnAnimalForeignKey = 'animalId';
const String columnTitle = 'title';
const String columnDueDate = 'dueDate';
const String columnIsCompleted = 'isCompleted';

const String tableTodoSchedule = 'todo_schedule';
const String columnScheduleId = 'id';
const String columnStartTime = 'startTime';
const String columnEndTime = 'endTime';
const String columnDate = 'date';
const String columnScheduleTitle = 'title';
const String columnLocation = 'location';
const String columnOwner = 'owner';
const String columnCardColor = 'cardColor';

const String tableNotifications = 'notifications';
const String columnNotificationId = 'id';
const String columnNotificationAssetIcon = 'assetIcon';
const String columnNotificationTitle = 'title';
const String columnNotificationTime = 'time';
const String columnNotificationDate = 'date';

const String tableChatMessages = 'chat_messages';
const String columnChatId = 'id';
const String columnChatText = 'text';
const String columnChatIsUser = 'isUser';
const String columnChatTimestamp = 'timestamp';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static const _databaseName = 'pet_manager.db';
  static const _databaseVersion = 5;

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onConfigure: _onConfigure,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableAnimals (
        $columnAnimalId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnName TEXT NOT NULL,
        $columnSex TEXT NOT NULL,
        $columnImageUrl TEXT NOT NULL,
        $columnType TEXT NOT NULL,
        $columnBreed TEXT NOT NULL,
        $columnDateOfBirth TEXT NOT NULL,
        $columnWeight REAL NOT NULL,
        $columnAllergies TEXT NOT NULL,
        $columnCreatedAt TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE $tableAnimalTodoTasks (
        $columnTaskId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnAnimalForeignKey INTEGER NOT NULL,
        $columnTitle TEXT NOT NULL,
        $columnDueDate TEXT NOT NULL,
        $columnIsCompleted INTEGER NOT NULL,
        FOREIGN KEY($columnAnimalForeignKey) REFERENCES $tableAnimals($columnAnimalId) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE $tableTodoSchedule (
        $columnScheduleId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnStartTime TEXT NOT NULL,
        $columnEndTime TEXT NOT NULL,
        $columnDate TEXT NOT NULL,
        $columnScheduleTitle TEXT NOT NULL,
        $columnLocation TEXT NOT NULL,
        $columnOwner TEXT NOT NULL,
        $columnCardColor INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE $tableNotifications (
        $columnNotificationId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnNotificationAssetIcon TEXT NOT NULL,
        $columnNotificationTitle TEXT NOT NULL,
        $columnNotificationTime TEXT NOT NULL,
        $columnNotificationDate TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE $tableChatMessages (
        $columnChatId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnChatText TEXT NOT NULL,
        $columnChatIsUser INTEGER NOT NULL,
        $columnChatTimestamp TEXT NOT NULL
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute(
        'ALTER TABLE $tableAnimals ADD COLUMN $columnCreatedAt TEXT',
      );
      final nowIso = DateTime.now().toIso8601String();
      await db.update(tableAnimals, {columnCreatedAt: nowIso});
    }

    if (oldVersion < 3) {
      await db.execute('''
        CREATE TABLE IF NOT EXISTS $tableTodoSchedule (
          $columnScheduleId INTEGER PRIMARY KEY AUTOINCREMENT,
          $columnStartTime TEXT NOT NULL,
          $columnEndTime TEXT NOT NULL,
          $columnDate TEXT NOT NULL,
          $columnScheduleTitle TEXT NOT NULL,
          $columnLocation TEXT NOT NULL,
          $columnOwner TEXT NOT NULL,
          $columnCardColor INTEGER NOT NULL
        )
      ''');
    }

    if (oldVersion < 4) {
      await db.execute('''
        CREATE TABLE IF NOT EXISTS $tableNotifications (
          $columnNotificationId INTEGER PRIMARY KEY AUTOINCREMENT,
          $columnNotificationAssetIcon TEXT NOT NULL,
          $columnNotificationTitle TEXT NOT NULL,
          $columnNotificationTime TEXT NOT NULL,
          $columnNotificationDate TEXT NOT NULL
        )
      ''');
    }

    if (oldVersion < 5) {
      await db.execute('''
        CREATE TABLE IF NOT EXISTS $tableChatMessages (
          $columnChatId INTEGER PRIMARY KEY AUTOINCREMENT,
          $columnChatText TEXT NOT NULL,
          $columnChatIsUser INTEGER NOT NULL,
          $columnChatTimestamp TEXT NOT NULL
        )
      ''');
    }
  }
}
