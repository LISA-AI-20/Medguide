# Medguide

A Flutter application project exploring medicine information and healthcare-related utilities.

## Project Overview

Medguide is organised as a mobile application with screens and components for medicine information, pharmacy-related browsing, doctors, hospitals, profile features, and text-recognition workflows.

This README describes the visible project structure and dependencies. Confirm each screen's current behaviour in the app before treating it as a completed feature.

## Technology Stack

- Flutter
- Dart
- Google ML Kit Text Recognition
- Camera and image picker packages
- Geolocator and geocoding
- Shared Preferences
- Permission Handler
- Path Provider

## Project Structure

The `lib` directory contains the application entry point, screens, models, and local data. Platform-specific folders contain the Android and other Flutter platform project files.

The repository also contains a nested `mediguide_app` directory. Before removing or merging anything, compare both project trees and confirm which one is the active source of truth.

## Requirements

- Flutter SDK compatible with the project's `pubspec.yaml`
- Dart SDK compatible with the installed Flutter version
- Android Studio or another supported Flutter development environment

## Getting Started

```bash
git clone https://github.com/LISA-AI-20/Medguide.git
cd Medguide
flutter pub get
flutter run
```

If the actual app entry point is inside the nested `mediguide_app` directory, run the commands from that directory instead.

## Permissions

Depending on the screens used, the app may request camera, photo-library, or location permissions. Review platform-specific permission configuration before building or publishing.

## Important Disclaimer

Medguide is an educational/software project, not a medical device or a substitute for professional medical advice. Medicine information should be verified against reliable, up-to-date sources. Users should consult qualified healthcare professionals for diagnosis and treatment decisions.
