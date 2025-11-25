# Contributing to ZoneSync

Thanks for your interest in contributing! Here's how to get started.

## Development Setup

1. Fork the repo
2. Clone your fork: `git clone https://github.com/YOUR_USERNAME/ZoneSync.git`
3. Create a feature branch: `git checkout -b feature/your-feature`
4. Open `ZoneSync.xcodeproj` in Xcode

## Branching Model

- `main` – production-ready code
- `feature/...` – new features
- `fix/...` – bug fixes
- `docs/...` – documentation

## Commit Messages

Use clear, descriptive commit messages:

```
feat: add DST warning notifications
fix: correct timezone offset calculation
docs: update README with setup instructions
test: add unit tests for TimeZoneService
```

## Pull Request Process

1. Ensure all tests pass: `xcodebuild test -scheme ZoneSync`
2. Add tests for new features
3. Update documentation if needed
4. Create a PR with a clear description
5. Link related issues (if any)

## Code Style

- Use Swift naming conventions (camelCase for variables/functions)
- Keep functions small and focused
- Add comments for complex logic
- Use `@MainActor` for UI updates
- Prefer `async/await` over completion handlers

## Testing

All new features must include unit tests:

```swift
func testNewFeature() async throws {
    // Arrange
    let input = ...
    
    // Act
    let result = await sut.performAction(input)
    
    // Assert
    XCTAssertEqual(result, expected)
}
```

## Questions?

Open an issue or start a discussion in the repo.
