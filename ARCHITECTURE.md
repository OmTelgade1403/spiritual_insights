# Architecture & Development Guide

## Project Architecture Overview

### Layered Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    PRESENTATION LAYER                        │
│  (UI, Screens, Widgets, Navigation, State Management)      │
├─────────────────────────────────────────────────────────────┤
│                    DOMAIN LAYER (Optional)                    │
│  (Use Cases, Entities, Repository Interfaces)              │
├─────────────────────────────────────────────────────────────┤
│                      DATA LAYER                             │
│  (Repositories, Models, Data Sources, Firestore)          │
├─────────────────────────────────────────────────────────────┤
│                      CORE LAYER                             │
│  (DI, Providers, Routing, Theme, Config)                   │
└─────────────────────────────────────────────────────────────┘
```

### Data Flow

```
User Interaction
    ↓
Screen/Widget (UI)
    ↓
StateNotifier/Provider (State Management)
    ↓
Repository (Business Logic & Data Access)
    ↓
Firestore/Local Data (Persistence)
```

## Clean Architecture Principles

### 1. Separation of Concerns
Each layer has a specific responsibility:
- **Presentation**: What the user sees
- **Domain**: What the app does (business logic)
- **Data**: How to get/store data
- **Core**: App-wide utilities and setup

### 2. Dependency Inversion
```dart
// ✅ Good: Depend on abstraction
abstract class UserRepository {
  Future<UserProfile> getUser(String id);
}

class FirestoreUserRepository implements UserRepository {
  // concrete implementation
}

// Use with DI
final repo = GetIt.instance<UserRepository>();

// ❌ Bad: Direct dependency
final firestore = FirebaseFirestore.instance;
repo = FirestoreUserRepository(firestore);
```

### 3. Single Responsibility Principle
```dart
// ✅ Good: Repository focuses only on data
class UserRepository {
  Future<UserProfile> getUser(String id) async { /* ... */ }
}

// ❌ Bad: Repository mixing concerns
class UserRepository {
  Future<UserProfile> getUser(String id) async {
    // data fetching
    // validation
    // analytics
    // error handling
    // logging
  }
}
```

### 4. Open/Closed Principle
```dart
// ✅ Good: Easy to extend without modifying
class FeatureCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  // Uses composition and properties
}

// ❌ Bad: Hard to extend
class HomeFeatureCard extends StatelessWidget {
  // Only works for home, not reusable
}
```

## State Management with Riverpod

### Providers

```dart
// Simple State
final counterProvider = StateProvider<int>((ref) => 0);

// Async Data
final userProvider = FutureProvider.family<UserProfile, String>((ref, userId) {
  return ref.watch(userRepositoryProvider).getUser(userId);
});

// Stream Data (Real-time)
final userStreamProvider = StreamProvider.family<UserProfile, String>((ref, userId) {
  return ref.watch(userRepositoryProvider).streamUser(userId);
});

// Combined Providers
final userWithPostsProvider = FutureProvider<(UserProfile, List<Post>)>((ref) async {
  final user = await ref.watch(userProvider).future;
  final posts = await ref.watch(userPostsProvider).future;
  return (user, posts);
});

// Custom Notifier
class UserNotifier extends StateNotifier<UserProfile?> {
  UserNotifier(this.ref) : super(null);
  
  final Ref ref;
  
  Future<void> loadUser(String id) async {
    state = await ref.watch(userRepositoryProvider).getUser(id);
  }
}

final userNotifierProvider = StateNotifierProvider<UserNotifier, UserProfile?>((ref) {
  return UserNotifier(ref);
});
```

### Using Providers in Widgets

```dart
// ConsumerWidget for simple access
class UserCard extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider('123'));
    
    return user.when(
      loading: () => LoadingWidget(),
      error: (err, stack) => ErrorWidget(error: err),
      data: (user) => UserProfile(user: user),
    );
  }
}

// ConsumerStatefulWidget for complex state
class ComplexWidget extends ConsumerStatefulWidget {
  @override
  ConsumerState<ComplexWidget> createState() => _ComplexWidgetState();
}

class _ComplexWidgetState extends ConsumerState<ComplexWidget> {
  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider('123'));
    return user.when(/* ... */);
  }
  
  @override
  void initState() {
    super.initState();
    ref.refresh(userProvider('123'));
  }
}
```

## Firestore Repository Pattern

### Define Interface (Optional but Recommended)

```dart
abstract class UserRepository {
  Future<UserProfile?> getUser(String userId);
  Future<void> saveUser(UserProfile profile);
  Stream<UserProfile?> watchUser(String userId);
}
```

### Implement Repository

```dart
class FirestoreUserRepository implements UserRepository {
  final FirebaseFirestore _firestore;
  
  FirestoreUserRepository(this._firestore);

  @override
  Future<UserProfile?> getUser(String userId) async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .get();
      
      if (doc.exists) {
        return UserProfile.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error getting user: $e');
      rethrow;
    }
  }

  @override
  Future<void> saveUser(UserProfile profile) async {
    try {
      await _firestore
          .collection('users')
          .doc(profile.userId)
          .set(profile.toFirestore(), SetOptions(merge: true));
    } catch (e) {
      print('Error saving user: $e');
      rethrow;
    }
  }

  @override
  Stream<UserProfile?> watchUser(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .snapshots()
        .map((doc) {
      if (doc.exists) {
        return UserProfile.fromFirestore(doc);
      }
      return null;
    }).handleError((e) {
      print('Error watching user: $e');
      rethrow;
    });
  }
}
```

### Use Provider

```dart
final userRepositoryProvider = Provider<UserRepository>((ref) {
  return FirestoreUserRepository(FirebaseFirestore.instance);
});

final userProvider = FutureProvider.family<UserProfile?, String>((ref, userId) {
  return ref.watch(userRepositoryProvider).getUser(userId);
});

final userWatchProvider = StreamProvider.family<UserProfile?, String>((ref, userId) {
  return ref.watch(userRepositoryProvider).watchUser(userId);
});
```

## Model/Entity Classes

### Best Practices

```dart
class UserProfile extends Equatable {
  final String userId;
  final String email;
  final String language;
  final DateTime createdAt;

  const UserProfile({
    required this.userId,
    required this.email,
    required this.language,
    required this.createdAt,
  });

  // Firestore serialization
  factory UserProfile.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserProfile(
      userId: doc.id,
      email: data['email'] ?? '',
      language: data['language'] ?? 'en',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'language': language,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // CopyWith for immutability
  UserProfile copyWith({
    String? userId,
    String? email,
    String? language,
    DateTime? createdAt,
  }) {
    return UserProfile(
      userId: userId ?? this.userId,
      email: email ?? this.email,
      language: language ?? this.language,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [userId, email, language, createdAt];
}
```

## Widget Structure

### Page Widgets (Full Screen)

```dart
// Simple ConsumerWidget
class HomeScreen extends ConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: // content
    );
  }
}

// Stateful with lifecycle
class JapMalaScreen extends ConsumerStatefulWidget {
  const JapMalaScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<JapMalaScreen> createState() => _JapMalaScreenState();
}

class _JapMalaScreenState extends ConsumerState<JapMalaScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jap Mala')),
      body: // content with animation
    );
  }
}
```

### Reusable Widgets

```dart
// Simple stateless component
class FeatureCard extends StatelessWidget {
  final String title;
  final Icon icon;
  final VoidCallback onTap;

  const FeatureCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // card content
      ),
    );
  }
}
```

## Error Handling

### Try-Catch Pattern

```dart
Future<UserProfile?> getUser(String userId) async {
  try {
    final doc = await _firestore
        .collection('users')
        .doc(userId)
        .get();
    
    if (doc.exists) {
      return UserProfile.fromFirestore(doc);
    }
    return null;
  } on FirebaseException catch (e) {
    // Handle Firebase-specific errors
    print('Firebase error getting user: ${e.message}');
    rethrow;
  } catch (e) {
    // Handle general errors
    print('Unexpected error: $e');
    rethrow;
  }
}
```

### In Widgets

```dart
futureData.when(
  loading: () => const CircularProgressIndicator(),
  error: (error, stackTrace) {
    return ErrorWidget(error: error.toString());
  },
  data: (data) => SecurityContent(data: data),
);
```

## Testing Best Practices

```dart
// Unit Test for Repository
void main() {
  test('getUser returns UserProfile from Firestore', () async {
    // Arrange
    final mockFirestore = MockFirebaseFirestore();
    final repository = FirestoreUserRepository(mockFirestore);

    // Act
    final user = await repository.getUser('123');

    // Assert
    expect(user?.userId, '123');
  });
}

// Widget Test
void main() {
  testWidgets('FeatureCard navigates on tap', (tester) async {
    // Arrange
    bool tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FeatureCard(
            title: 'Test',
            icon: Icon(Icons.test),
            onTap: () => tapped = true,
          ),
        ),
      ),
    );

    // Act
    await tester.tap(find.byType(FeatureCard));

    // Assert
    expect(tapped, true);
  });
}
```

## Code Organization Checklist

✅ Single Responsibility: Each class has one reason to change
✅ Dependency Injection: Dependencies are injected, not created
✅ Testability: Code is easy to test
✅ Readability: Clear naming and structure
✅ Reusability: Components are composable
✅ Maintainability: Changes are localized
✅ Performance: No unnecessary rebuilds or database calls
✅ Documentation: Public APIs have doc comments

## Common Mistakes to Avoid

```dart
// ❌ DON'T: Direct Firebase calls in widgets
class BadWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: FirebaseFirestore.instance.collection('users').doc('123').get(),
      builder: (context, snapshot) => // widget
    );
  }
}

// ✅ DO: Use providers
class GoodWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider('123'));
    return user.when(/* ... */);
  }
}

// ❌ DON'T: Mutable global state
User globalUser = User(...);

// ✅ DO: Immutable riverpod providers
final userProvider = StateProvider<User>((ref) => User(...));

// ❌ DON'T: God classes
class Firebase Services {
  // 500 methods...
}

// ✅ DO: Single responsibility
class UserRepository { /* user operations */ }
class AudioRepository { /* audio operations */ }
class VideoRepository { /* video operations */ }
```

## Performance Optimization

### Prevent Unnecessary Rebuilds

```dart
// ✅ Selective watching
final user = ref.watch(userProvider.select((user) => user.name));

// ✅ Cache expensive computations
final expensiveProvider = Provider<String>((ref) {
  return computeExpensive(); // Called once, then cached
});

// Use .family for parameterized providers
final userProvider = FutureProvider.family<UserProfile, String>((ref, userId) {
  // Separate cache for each userID
});
```

### Lazy Loading

```dart
// Defer loading until needed
class HomeScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      children: [
        // Load immediately
        LoadedSection(),
        // Load lazily with visibility detection
        VisibilityDetector(
          onVisibilityChanged: (info) {
            if (info.visibleFraction > 0) {
              ref.read(lazyDataProvider);
            }
          },
          child: LazySection(),
        ),
      ],
    );
  }
}
```

---

**Follow these principles to build scalable, maintainable,Flutter applications for Spiritual Insights!**
