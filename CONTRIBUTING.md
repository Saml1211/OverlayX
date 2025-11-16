# Contributing to OverlayX

Thank you for your interest in contributing to OverlayX! This guide will help you get started.

## Development Setup

### Prerequisites
- macOS 11.0 or later
- Xcode 13.0 or later
- Git

### Getting Started

1. **Fork and Clone**
   ```bash
   git clone https://github.com/Saml1211/overlayx.git
   cd overlayx
   ```

2. **Build the Project**
   - See [BUILD.md](BUILD.md) for detailed build instructions
   - Quick start: Open in Xcode and build (⌘B)

3. **Run Locally**
   - Press ⌘R in Xcode to run
   - Grant Accessibility permissions when prompted

## Code Style

- Use Swift conventions and idioms
- Keep code simple and readable (KISS principle)
- Don't add features you don't need yet (YAGNI principle)
- Follow existing patterns in the codebase
- Add logging for errors and important state changes
- Use guard statements for early returns

## Making Changes

1. **Create a Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make Your Changes**
   - Keep commits focused and atomic
   - Write clear commit messages
   - Test your changes thoroughly

3. **Code Quality**
   - Ensure code compiles without warnings
   - Test on multiple macOS versions if possible
   - Verify multi-monitor support still works

## Submitting Changes

1. **Commit Your Changes**
   ```bash
   git add .
   git commit -m "Brief description of changes"
   ```

2. **Push to Your Fork**
   ```bash
   git push origin feature/your-feature-name
   ```

3. **Open a Pull Request**
   - Go to the original repository
   - Click "New Pull Request"
   - Select your branch
   - Describe your changes clearly

## Pull Request Guidelines

- **Title**: Clear, concise description
- **Description**: Explain what and why, not just how
- **Testing**: Describe how you tested the changes
- **Screenshots**: Include for UI changes
- **Breaking Changes**: Clearly mark any breaking changes

## Reporting Issues

When reporting bugs, please include:
- macOS version
- OverlayX version
- Steps to reproduce
- Expected vs actual behavior
- Relevant logs (check Console.app for OverlayX logs)

## Feature Requests

- Check existing issues first
- Explain the use case clearly
- Keep scope minimal (YAGNI)
- Consider if it fits the project's goals

## Code Review Process

- Maintainers will review PRs as time allows
- Be patient and responsive to feedback
- Small, focused PRs are reviewed faster
- Breaking changes require more discussion

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

## Questions?

Feel free to open an issue for questions or discussion!
