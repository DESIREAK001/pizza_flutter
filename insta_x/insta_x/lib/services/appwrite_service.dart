import 'dart:typed_data';  // Explicit import for Uint8List
import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as models;
import '../environment.dart';

class AppwriteService {
  late final Client _client;
  late final Account _account;
  late final Databases _databases;
  late final Storage _storage;
  late final Realtime _realtime;
  
  static final AppwriteService _instance = AppwriteService._internal();
  factory AppwriteService() => _instance;
  
  AppwriteService._internal() {
    _client = Client()
        .setEndpoint(Environment.appwriteEndpoint)
        .setProject(Environment.appwriteProjectId);
    
    _account = Account(_client);
    _databases = Databases(_client);
    _storage = Storage(_client);
    _realtime = Realtime(_client);
  }
  
  // Auth methods
  Future<models.User> signUp(String email, String password, String name) async {
    return await _account.create(
      userId: ID.unique(),
      email: email,
      password: password,
      name: name,
    );
  }
  
  Future<models.Session> signIn(String email, String password) async {
    return await _account.createEmailPasswordSession(
      email: email,
      password: password,
    );
  }
  
  Future<void> signOut() async {
    try {
      await _account.deleteSession(sessionId: 'current');
    } catch (e) {
      print('Sign out error: $e');
    }
  }
  
  Future<models.User?> getCurrentUser() async {
    try {
      return await _account.get();
    } catch (e) {
      return null;
    }
  }
  
  // Database methods
  Future<models.Document> createPost(Map<String, dynamic> data) async {
    return await _databases.createDocument(
      databaseId: Environment.databaseId,
      collectionId: Environment.postsCollectionId,
      documentId: ID.unique(),
      data: data,
    );
  }
  
  Future<models.DocumentList> getPosts() async {
    return await _databases.listDocuments(
      databaseId: Environment.databaseId,
      collectionId: Environment.postsCollectionId,
      queries: [
        Query.orderDesc('createdAt'),
        Query.limit(20),
      ],
    );
  }
  
  // Storage methods - FIXED VERSION (Option B)
  Future<Uint8List> getImagePreview(String fileId) async {
    final result = await _storage.getFilePreview(
      bucketId: Environment.imagesBucketId,
      fileId: fileId,
      width: 300,
      height: 300,
    );
    return result;
  }
  
Future<models.File> uploadImage(String path, String fileName) async {
    final inputFile = InputFile.fromPath(path: path, filename: fileName);
    return await _storage.createFile(
      bucketId: Environment.imagesBucketId,
      fileId: ID.unique(),
      file: inputFile,
    );
  }  
  // Real-time updates - FIXED VERSION
  void subscribeToPosts(void Function(RealtimeMessage) callback) {
    _realtime.subscribe([
      'databases.${Environment.databaseId}.collections.${Environment.postsCollectionId}.documents'
    ]).stream.listen(callback);  // Added .stream
  }
  
  // Helper method to get image URL (alternative to getImagePreview)
  String getImageUrl(String fileId) {
    return '${Environment.appwriteEndpoint}/storage/buckets/${Environment.imagesBucketId}/files/$fileId/preview?width=300&height=300&project=${Environment.appwriteProjectId}';
  }
}