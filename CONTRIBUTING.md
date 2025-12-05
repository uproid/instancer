# Contributing to Instancer

Thank you for considering contributing to Instancer! We welcome contributions from the community and appreciate your effort to improve the project. This guide will help you get started with contributing.

## Getting Started

1. **Fork the Repository**
   - Click the "Fork" button at the top right of this page to create a copy of the repository under your GitHub account.

2. **Clone Your Fork**
   - Clone your forked repository to your local machine:
     ```bash
     git clone https://github.com/uproid/instancer.git
     ```
   - Navigate into your project directory:
     ```bash
     cd instancer
     ```

3. **Set Up the Development Environment**
   - Ensure you have Dart SDK installed (version 3.0.0 or higher recommended).
   - Install project dependencies:
     ```bash
     dart pub get
     ```

4. **Create a Branch**
   - Before making changes, create a new branch from the main branch:
     ```bash
     git checkout -b feature/your-feature-name
     ```

## Code Standards

- **Code Style**: Follow the Dart style guidelines. Use `dart format` for automatic formatting:
  ```bash
  dart format .
  ```
- **Analysis**: Ensure your code passes static analysis:
  ```bash
  dart analyze
  ```
- **Testing**: Ensure your changes are covered by tests. Run existing tests to verify your changes don't break anything:
  ```bash
  dart test
  ```
- **Documentation**: Add dartdoc comments for public APIs and update documentation as needed.

## Making Changes

1. **Implement Your Changes**
   - Make your changes or add new features.
   - Keep changes focused and atomic - one feature or fix per pull request.

2. **Write Tests**
   - Add unit tests for new features or bug fixes.
   - Ensure all tests pass locally before submitting.

3. **Update Documentation**
   - If your changes affect the usage or API, update the documentation accordingly.
   - Keep the `README.md`, `CHANGELOG.md`, and any other relevant documentation up-to-date.
   - Update examples in the `example/` directory if needed.

4. **Run Quality Checks**
   - Format your code:
     ```bash
     dart format .
     ```
   - Run static analysis:
     ```bash
     dart analyze
     ```
   - Run all tests:
     ```bash
     dart test
     ```

## Submitting Changes

1. **Commit Your Changes**
   - Commit your changes with a descriptive message following the conventional commits format:
     ```bash
     git add .
     git commit -m "feat: add support for async factories"
     git commit -m "fix: resolve issue with type registration"
     git commit -m "docs: update API reference examples"
     ```

2. **Push to Your Fork**
   - Push your changes to your fork:
     ```bash
     git push origin feature/your-feature-name
     ```

3. **Create a Pull Request**
   - Go to the original repository on GitHub.
   - Click on "New Pull Request" and select your branch from the "compare" dropdown.
   - Provide a descriptive title and detailed description of your changes.
   - Reference any related issues (e.g., "Fixes #123").
   - Submit the pull request.

## Code Review Process

- **Review**: Project maintainers will review your pull request. They might request changes or provide feedback.
- **Address Feedback**: Make any necessary changes based on the feedback you receive.
- **Merge**: Once your pull request is approved and all checks pass, it will be merged into the main branch.

## Issues and Bug Reports

- **Report Issues**: If you encounter any issues or bugs, please create an issue on the GitHub repository with:
  - A clear and descriptive title
  - Steps to reproduce the issue
  - Expected behavior vs actual behavior
  - Dart/Flutter version and environment details
  - Code samples if applicable

- **Feature Requests**: Feel free to propose new features or enhancements by creating a feature request issue with:
  - A clear description of the feature
  - Use cases and benefits
  - Any implementation ideas you might have

## Pull Request Guidelines

- Keep pull requests focused on a single feature or fix
- Update tests and documentation
- Ensure all CI checks pass
- Respond to review comments promptly
- Keep your branch up to date with the main branch

## Development Tips

- Run tests continuously during development:
  ```bash
  dart test --reporter=expanded
  ```
- Use descriptive variable and function names
- Keep functions small and focused
- Add comments for complex logic
- Follow the existing code structure and patterns

## Contact

If you have any questions or need further assistance, please:
- Open a discussion on GitHub
- Create an issue for bug reports or feature requests
- Contact us at: **info@uproid.com**

## Additional Resources

- [Dart Style Guide](https://dart.dev/effective-dart/style)
- [Dart Effective Dart](https://dart.dev/guides/language/effective-dart)
- [Project Documentation](https://github.com/uproid/instancer)
- [Package on pub.dev](https://pub.dev/packages/instancer)

## Code of Conduct

Please note that this project follows a Code of Conduct. By participating in this project, you agree to abide by its terms:

- Be respectful and inclusive
- Welcome newcomers and help them get started
- Provide constructive feedback
- Focus on what is best for the community
- Show empathy towards other community members

Thank you for contributing to Instancer! 🚀

---

### Contact us
**Email:** info@uproid.com  
**GitHub:** [@uproid](https://github.com/uproid)
