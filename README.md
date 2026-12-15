# TechniHome

> A Flutter application for managing homes, equipment and maintenance requests.

## Overview

TechniHome organizes the information needed to look after a property: buildings, homes, rooms, equipment, faults, complaints and technical interventions. Data is stored locally in SQLite. The project combines finished account and management screens with a wider data layer prepared for future features.

## Project Objectives

- Centralize property and equipment records.
- Structure the maintenance process, from fault report to intervention.
- Build a clear data model that can support residents and technicians.

## Features

### Available Screens

- Sign-in, registration and password recovery interfaces.
- Home screen with requests, equipment, settings and recent activities.
- Equipment management with name, quantity and equipment number.
- Forms for properties, homes and rooms.

### Data Layer

- Local create, read, update and delete services for properties, homes, rooms, equipment and users.
- Services for faults, complaints, interventions, reports, payments, reviews and registrations.

## Technologies Used

| Technology | Usage |
|---|---|
| Flutter | Cross-platform UI framework (Material Design) |
| Dart `^3.6.1` | Programming language |
| `sqflite` 2.4 | Local SQLite database |
| `path` | Database file location |
| `provider` 6.1 | Declared for state management |
| `shimmer` 3.0 | Declared for loading placeholders |

## UI/UX Design

- A strong red identity (`#E32636`) with black buttons and white input fields.
- An original isometric house logo.
- Rounded controls and generous spacing.
- Custom house artwork drawn with `CustomPainter`.

## Project Architecture

The code follows a layered structure inspired by MVVM.

| Layer | Location | Responsibility |
|---|---|---|
| Models | `lib/models/` | Entities and database mapping |
| Services | `lib/services/` | SQLite access, one service per entity |
| View models | `lib/viewmodels/` | Operations exposed to the interface |
| Views | `lib/views/` | Screens and forms |

## Installation

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart `^3.6.1`
- Android Studio, Xcode or Chrome, depending on the target platform
- Git

### Setup

```bash
git clone https://github.com/dhiasaied/TechniHome.git
cd TechniHome
flutter pub get
```

## Getting Started

Connect an Android or iOS device, or start an emulator, then run:

```bash
flutter run
```

Create an Android release build:

```bash
flutter build apk --release
```

Check the code with the static analyzer:

```bash
flutter analyze
```

`sqflite` does not support web browsers, so use a mobile or macOS target for data features.

## Project Structure

```text
TechniHome/
├── documentation/                  # Interface mock-ups
├── assets/images/                  # Application illustrations
├── lib/main.dart                   # Entry point and theme
├── lib/config/theme.dart           # Theme configuration
├── lib/models/                     # Property and maintenance entities
├── lib/services/                   # SQLite services
├── lib/viewmodels/                 # Presentation logic
├── lib/views/                      # Application screens
├── lib/widgets/house_painter.dart  # Custom house drawing
└── pubspec.yaml                    # Dependencies and assets
```

## Configuration

No server or API key is required. SQLite files are created automatically in the application database folder. Database names and tables are defined in each file of `lib/services/`.

## Screenshots & Preview

The design mock-ups show the welcome, registration, sign-in and password recovery screens.

| Welcome | Registration | Sign-in | Password recovery |
|:---:|:---:|:---:|:---:|
| ![Welcome screen mock-up](documentation/2.jpg) | ![Registration screen mock-up](documentation/3.jpg) | ![Sign-in screen mock-up](documentation/4.jpg) | ![Password recovery screen mock-up](documentation/5.jpg) |

## Video Presentation

No video presentation is currently available for this project.

## Performance & Optimization

- Database connections are opened once and reused by each service.
- Records are loaded asynchronously, which keeps the interface responsive.
- Equipment lists are rendered on demand.

## Responsive Design

The interface targets phones, with `SafeArea` support, scrollable forms and a grid of home actions.

## Security

- Account forms validate email formats and required fields, and hide passwords.
- Database operations use parameterized conditions.
- Data remains on the device. Add password hashing and real session management before using the application with real accounts.

## Future Improvements

- Use one shared database and migration strategy for all services.
- Complete the fault, complaint and intervention screens.
- Add role-based spaces for residents and technicians.
- Add notifications and optional cloud synchronization.

## Author

**Dhia Eddine Saied** - Full Stack Developer and UI/UX Designer

- GitHub: [@dhiasaied](https://github.com/dhiasaied)
- LinkedIn: [saied-dhia](https://www.linkedin.com/in/saied-dhia/)
- TikTok: [@devdhia](https://www.tiktok.com/@devdhia)

## License

© Dhia Eddine Saied — All Rights Reserved.
