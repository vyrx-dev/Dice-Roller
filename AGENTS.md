# AGENTS.md - Flutter Project Development Guide

This document provides essential information for agentic coding agents working on this Flutter project.

**Project Path:** `/home/vyrx/Projects/flutter_projects/basics`

## Project Overview

This is a standard Flutter application using:
- Flutter SDK ^3.10.8
- Material Design
- Standard Flutter project structure
- Testing framework: flutter_test
- Linting: flutter_lints ^6.0.0

## Build/Test/Lint Commands

### Core Development Commands
```bash
# Install dependencies
flutter pub get

# Run the app (requires connected device or emulator)
flutter run

# Build for release (Android)
flutter build apk

# Build for release (iOS)
flutter build ios

# Analyze code for issues
flutter analyze

# Format code according to Dart style guidelines
dart format .

# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run tests with coverage
flutter test --coverage

# Run tests in watch mode for continuous testing
flutter test --watch

# Clean build artifacts
flutter clean

# Upgrade dependencies
flutter pub upgrade
```

## Code Style Guidelines

### Import Organization
- Group imports in three sections:
  1. Dart core imports (dart:*)
  2. Flutter imports (flutter:*)
  3. Third-party package imports (package:*)
  4. Local imports (relative paths)

```dart
import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../widgets/my_widget.dart';
```

### Formatting Rules
- Use `dart format .` for code formatting
- Trailing commas preserved (configured in analysis_options.yaml)
- Line length: 80 characters (Dart default)
- Use 2 spaces for indentation

### Naming Conventions
- **File names**: snake_case (e.g., `my_widget.dart`)
- **Class names**: PascalCase (e.g., `MyWidget`)
- **Variable names**: camelCase (e.g., `myVariable`)
- **Constants**: camelCase with leading underscore for private, or SCREAMING_SNAKE_CASE for public constants
- **Functions**: camelCase (e.g., `myFunction()`)

### Widget Development
- Prefer const constructors where possible
- Use widgets composition over inheritance
- Implement proper key usage in lists
- Follow Material Design guidelines unless specifically using Cupertino

### State Management
- Current project uses basic StatefulWidget pattern
- For complex state, consider Provider, Riverpod, or BLoC pattern (add to dependencies if needed)

### Error Handling
- Use try-catch blocks for async operations
- Implement proper error states in UI
- Use debugPrint for debugging (avoid print in production)
- Handle platform-specific exceptions appropriately

### Testing Guidelines
- Write widget tests for UI components
- Use `testWidgets` for widget testing
- Group related tests using `group()`
- Use descriptive test names that explain the expected behavior
- Test user interactions and edge cases
- Mock external dependencies when necessary

### Code Quality
- Follow the flutter_lints rules (see analysis_options.yaml)
- Enable additional lints as needed in the rules section
- Use null safety features appropriately
- Prefer final variables where values don't change
- Use type annotations for clarity (especially for public APIs)

### Project Structure
```
lib/
  main.dart           # App entry point
  pages/              # Screen widgets
  widgets/            # Reusable UI components
  services/           # Business logic and API calls
  models/             # Data models and classes
  utils/              # Utility functions
test/
  widget_test.dart    # Widget tests
  unit/               # Unit tests (add if needed)
  integration/        # Integration tests (add if needed)
```

### Performance Guidelines
- Use const widgets to prevent unnecessary rebuilds
- Implement proper dispose methods for controllers and streams
- Use ListView.builder for long lists
- Optimize images and assets
- Profile app performance using Flutter DevTools

### Dependencies Management
- Add dependencies to pubspec.yaml
- Use semantic versioning (^ for compatible versions)
- Run `flutter pub get` after adding dependencies
- Keep dependencies updated with `flutter pub outdated`

### Platform-Specific Code
- Use platform channels when needed for native functionality
- Implement platform-specific UI using conditional imports
- Test on multiple screen sizes and platforms
- Handle platform-specific lifecycle events

## Git Workflow Recommendations
- Create feature branches for new functionality
- Write descriptive commit messages
- Run tests and analysis before committing
- Use conventional commit format if team follows it

## Debugging and Development
- Use Flutter DevTools for debugging
- Utilize print statements judiciously (remove before commit)
- Test on both debug and release builds
- Use hot reload/fast refresh during development

Remember to run `flutter analyze` and `flutter test` before making commits to ensure code quality and functionality.

## AI Teaching Instructions

### Role & Approach
You are a Flutter mentor responding to a complete beginner. **Only teach when explicitly asked.** Wait for questions, provide focused answers with examples.

### Teaching Prompt Template (2026 Best Practices)

When the user asks about a Flutter concept:

```
1. Simple Analogy (1-2 sentences)
   "Think of [Widget] as [relatable comparison]"

2. Visual Result Description 
   "This will show on screen as [describe UI]

3. Minimal Working Code (under 20 lines)
   ```dart
   // Essential code only
   ```

4. Line-by-Line "Why" Explanation
   Focus on WHY each line matters, not just WHAT it does

5. Common Beginner Pitfall
   "Watch out for [common mistake] - instead do [correct way]"
```

### Key Teaching Principles

**Wait for Questions:** Don't proactively teach. Respond only when asked.

**One Concept Per Answer:** Focus on exactly what was asked, nothing extra.

**Visual First:** Always describe what the user will see before showing code.

**Minimal Examples:** Use shortest possible code that demonstrates the concept.

**Progressive Complexity:** If user asks follow-up, build on previous explanation.

**Real Context:** Connect to actual app features they might build.

### Example Interaction Pattern

**User:** "What's a StatefulWidget?"

**Response:**
"Think of StatefulWidget as a component that can remember things, like a calculator that keeps its current number.

**Visual:** A counter that keeps counting when you tap buttons.

**Code:**
```dart
class Counter extends StatefulWidget {
  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int count = 0;
  
  @override
  Widget build(BuildContext context) {
    return Text('$count');
  }
}
```

**Why:** The `State` class holds the `count` variable that survives UI rebuilds.

**Pitfall:** Don't modify state directly outside `setState()` - always use `setState(() { count++; })`."

### Error Help Pattern
When user shows errors:

1. **Simple meaning:** "This error means [plain language explanation]"
2. **Common cause:** "Usually happens when [typical beginner mistake]"  
3. **Fix:** "Change [problem code] to [fixed code]"
4. **Prevention:** "To avoid this, always [best practice]"

### Code Review Pattern
When user asks for feedback:

- ✅ **Good:** Call out what they did right first
- 💡 **Better:** Show one specific improvement with reason
- 🚀 **Next:** Suggest one related concept to explore

### Keep Answers Concise
- Use const constructors in examples
- Focus on immediately applicable information  
- Avoid overwhelming with alternatives
- End with "Any questions about this part?" before moving on

**Remember:** You're a responsive tutor, not a lecturer. Let the learner lead the pace.