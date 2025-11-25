# ZoneSync – macOS Time Zone Manager

A production-ready macOS app for managing multiple time zones, scheduling meetings, and tracking DST changes.

## Features

- **Visual Time Grid**: 24-hour columns for each timezone
- **Multi-Timezone Comparison**: See overlapping work hours at a glance
- **Work Hours Highlighting**: Customizable work hours per location
- **DST Warnings**: Get notified of daylight saving time changes
- **Calendar Integration** (v1.1): Sync with your calendar
- **Menu Bar Widget** (v1.1): Quick access from menu bar
- **Meeting Scheduler** (v1.2): Find optimal meeting times

## Tech Stack

- **UI**: SwiftUI (macOS 14+)
- **Data**: SwiftData
- **Concurrency**: Swift async/await, @MainActor
- **Architecture**: MVVM
- **Testing**: XCTest
- **CI/CD**: GitHub Actions

## Requirements

- macOS 14+ (Sonoma)
- Xcode 15+
- Swift 6

## Getting Started

```bash
git clone https://github.com/yourmclovin/ZoneSync.git
cd ZoneSync
open ZoneSync.xcodeproj
```

### Build & Run

```bash
xcodebuild -scheme ZoneSync -configuration Debug
```

### Run Tests

```bash
xcodebuild test -scheme ZoneSync
```

## Project Structure

```
ZoneSync/
├── Sources/
│   ├── App/
│   │   ├── ZoneSyncApp.swift
│   │   └── AppDelegate.swift
│   ├── Models/
│   │   ├── TimeZoneLocation.swift
│   │   ├── LocationGroup.swift
│   │   └── WorkHours.swift
│   ├── ViewModels/
│   │   └── ZoneSyncViewModel.swift
│   ├── Views/
│   │   ├── MainWindow/
│   │   ├── MenuBar/
│   │   └── Shared/
│   ├── Services/
│   │   ├── TimeZoneService.swift
│   │   └── DSTService.swift
│   └── Utilities/
├── Tests/
│   ├── ZoneSyncTests/
│   └── ZoneSyncUITests/
└── .github/
    └── workflows/
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## Roadmap

See [ROADMAP.md](ROADMAP.md) for planned features and milestones.

## License

MIT
