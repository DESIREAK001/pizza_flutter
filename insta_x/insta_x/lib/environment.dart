class Environment {
  static const String appwriteEndpoint = 'https://fra.cloud.appwrite.io/v1';
  static const String appwriteProjectId = '69b2a8b80037650d057e';
  static const String appwriteProjectName = 'InstaX';
  
  // Database IDs (you'll create these in Appwrite Console)
  static const String databaseId = 'main';  // Your database ID
  static const String usersCollectionId = 'users';  // For user profiles
  static const String postsCollectionId = 'posts';  // For posts
  static const String commentsCollectionId = 'comments';  // For comments
  
  // Storage Bucket IDs
  static const String imagesBucketId = 'images';  // For photos
  static const String videosBucketId = 'videos';  // For videos
}