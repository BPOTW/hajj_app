# Repository Constitution: Flutter Utility Suite

## 1. Global Directives (The "Law")

- **Tech Stack**: Flutter (Dart), Provider (State Management).
- **Principle**: **"Platform-First Native"**. Prioritize using platform-specific APIs (iOS/Android) through FFI or `dart:io` when available. Use packages only if they are thin wrappers around native code or provide necessary cross-platform functionality (e.g., Flutter Secure Storage).
- **Environment**: Mobile & Desktop Application. All logic must reside in the Dart Virtual Machine.

## 2. Token & Context Management

- **Efficiency**: Do not perform recursive directory scans.
- **Persistence**: Update `PROJECT_STATE.md` after every completed feature.
- **Discovery**: Always check `PROJECT_STATE.md` for current progress before initiating new tasks.

## 3. Skill & Knowledge References

_Note: Refer to these specialized files for detailed implementation rules:_

- **Logic**: `./.agent/skills/flutter-native-architect/SKILL.md`
- **Workflow**: `./.agent/skills/task-decomposer/SKILL.md`

## 4. Exclusion Zones (Do Not Touch)

- Ignore build artifacts.
- Ignore `android/` and `ios/` folders unless explicitly required for native integration.
