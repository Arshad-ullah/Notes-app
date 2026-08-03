# Offline-First Notes App
A Flutter application demonstrating an **offline-first architecture** using **Hive** for local persistence and a simulated remote data source. The app remains fully functional without an internet connection and synchronizes pending changes once connectivity is restored.

---

## Features
- Create, edit, and delete notes
- Offline-first data storage using Hive
- Automatic synchronization on button
- Local search (title and body)
- Notes sorted by last modified (newest first)
- Simulated network failures for testing
- Retry failed sync operations
- Debug screen for network simulation

---

## Tech Stack

- Flutter (3.44.8), dart(3.12.2 )
- Riverpod
- Hive
- GoRouter

---

## Project Structure

```text
lib/
└── src/
    ├── core/
    │   ├── constants/
    │   ├── di/
    │   ├── exceptions/
    │   ├── network/
    │   ├── routes/
    │   ├── theme/
    │   └── utils/
    │
    └── features/
        └── notes/
            ├── data/
            │   ├── datasources/
            │   ├── models/
            │   └── repositories/
            │
            ├── domain/
            │   ├── entities/
            │   └── repositories/
            │
            └── presentation/
                ├── providers/
                ├── screens/
                └── widgets/
```
---

# Architecture

The project follows a simplified **Clean Architecture**.

### Presentation Layer

Responsible for UI and state management.

- Screens
- Widgets
- Riverpod Providers

This layer never accesses Hive or the remote service directly.

---

### Domain Layer

Contains the application's business models and NoteRepository.

- NoteEntity
- NoteRepository

The domain layer is independent of Flutter, Hive, and networking.

---

### Data Layer

Responsible for reading and writing data.

Contains:

- LocalDataSource (Hive)
- RemoteDataSource (simulated server)
- NoteModel
- NoteRepositoryImpl

The repository coordinates communication between local storage and the remote source.

---

# Running the Project

## 1. Clone

```bash
git clone <repository-url>
```

## 2. Install dependencies

```bash
flutter pub get
```

## 3. Generate Hive adapters

```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

## 4. Run

```bash
flutter run
```

---

# Offline Mode

Open the **Debug Settings** screen.

Enable:

```
Simulate Offline
```

When enabled:

- All notes continue to save locally.
- No remote synchronization occurs.
- New or modified notes are marked with the **Pending Sync** icon, indicating they are stored locally and waiting to be uploaded when network connectivity is available.

Disable Offline Mode to allow synchronization.

---

# Failure Injection

The Debug Settings screen contains a **Failure Rate** slider.

Example:

- **0%** → All uploads succeed.
- **30%** → Approximately 30% of uploads fail.
- **100%** → Every upload fails.

Failed uploads are marked with **Failed** status and can be retried.

---

# Synchronization Flow

1. Save note locally.
2. Check connectivity.
3. If offline:
   - Mark note as **Pending** Icon.
4. If online:
   - Upload note to the simulated server.
5. On success:
   - Status becomes **Synced** mark icon.
6. On failure:
   - Status becomes **Failed** retry icon.

---

# Conflict Resolution Strategy

I use a Preserve Both strategy. During synchronization, if both the local and remote versions of the same note have been modified since their last synchronized state, the app detects a conflict instead of overwriting either version.

Both versions are preserved, and a conflict copy is created so that no changes are lost. The user is notified of the conflict and can compare both versions before choosing to:

Keep the local version.
Keep the remote version.
Merge the content manually into a new version.

After the conflict is resolved, the temporary conflict copy is removed, leaving only the final version.

---

# Known Limitations

- Remote server is simulated.
- Network failures are randomly generated.

- No background synchronization.
- Retry is manually triggered after failures.
- Deleted notes are soft-deleted locally only.

---

# What I Would Do With Two More Days

If given more development time, I would:

- Integrate Firebase Firestore or a REST API instead of the simulated remote source.
- Replace the simulated connectivity with real connectivity monitoring.
- Add automatic background synchronization.
- Introduce dependency injection interfaces for data sources to improve testability.
- Improve unit and widget test coverage.
- Add pagination and pull-to-refresh.


---

## Testing

The project includes automated unit and widget tests covering:

- **HiveLocalDataSource**
  - Save a note locally.
  - Retrieve a note by its ID.

- **FakeRemoteDataSource**
  - Successful note upload.
  - Network failure during upload (`NetworkException`).

- **NoteCard Widget**
  - Verify the Delete action is visible.
  - Verify tapping Delete invokes the `onDelete` callback.
  - Verify tapping Delete does not trigger the note's `onTap` callback.

