# Contributing to Cursor on Rails

Thank you for your interest in contributing! This document provides guidelines and instructions for contributing to the project.

## Current Status

🚧 **Early Development** - We're currently in Phase 0 (Discovery & Experimentation). The project is not yet ready for code contributions, but we welcome feedback and ideas!

## How to Contribute Now

### 1. Share Your Experience
- Open an issue describing your Cursor usage patterns
- Share token-heavy workflows you'd like to optimize
- Suggest features you'd find valuable

### 2. Test Experimental Hooks
Once we have experimental hooks available, we'll need testers to:
- Run hooks in real projects
- Report accuracy of token tracking
- Provide feedback on UX (are rails annoying or helpful?)
- Share edge cases and bugs

### 3. Spread the Word
- Star the repository
- Share on social media
- Mention in AI developer communities

## Future Contributions (Phase 2+)

Once the MVP is ready, we'll welcome:

### Code Contributions
- Bug fixes
- Feature implementations
- Performance improvements
- Test coverage

### Documentation
- Improve README and docs
- Write tutorials and guides
- Create video demonstrations
- Translate documentation

### Templates & Resources
- Hook templates for common scenarios
- .cursorrules optimizations
- Skill templates
- Best practice guides

## Development Setup

### Prerequisites
- Node.js 18+
- VSCode with extension development setup
- Cursor IDE (for testing)
- Git

### Getting Started

```bash
# Fork the repository on GitHub

# Clone your fork
git clone https://github.com/gtarpenning/cursor-on-rails.git
cd cursor-on-rails

# Add upstream remote
git remote add upstream https://github.com/gtarpenning/cursor-on-rails.git

# Install dependencies
npm install

# Create a branch for your work
git checkout -b feature/your-feature-name
```

### Running During Development

```bash
# Watch for changes
npm run watch

# In VSCode, press F5 to launch Extension Development Host

# Run tests
npm test

# Lint code
npm run lint
```

## Code Style

We follow these principles:
- **Simple and elegant**: Prefer straightforward functions over complex abstractions
- **Minimal comments**: Code should be self-documenting; comment only when necessary
- **TypeScript strict mode**: Ensure type safety
- **Consistent formatting**: Use Prettier (will be configured)

## Commit Messages

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
feat: add token estimation using tiktoken
fix: correct file size calculation in hook
docs: update README with installation steps
test: add unit tests for cost calculator
refactor: simplify rail engine logic
chore: update dependencies
```

## Pull Request Process

### Before Submitting
1. Ensure your code builds without errors
2. Run tests and ensure they pass
3. Update documentation if needed
4. Test manually in Extension Development Host

### PR Guidelines
1. Create a PR from your fork to the main repository
2. Fill out the PR template (will be added in Phase 2)
3. Link any related issues
4. Provide clear description of changes
5. Include screenshots/GIFs for UI changes

### Review Process
1. Maintainer(s) will review your PR
2. Address any requested changes
3. Once approved, PR will be merged
4. Your contribution will be credited in CHANGELOG

## Issue Guidelines

### Reporting Bugs

**Before filing**:
- Search existing issues
- Ensure you're using the latest version

**Include**:
- Clear description of the problem
- Steps to reproduce
- Expected vs actual behavior
- VSCode version
- Cursor version
- Extension version
- Relevant logs/screenshots

**Template**:
```markdown
## Bug Description
Clear and concise description of the bug.

## Steps to Reproduce
1. Go to '...'
2. Click on '...'
3. See error

## Expected Behavior
What you expected to happen.

## Actual Behavior
What actually happened.

## Environment
- VSCode Version: 
- Cursor Version: 
- Extension Version: 
- OS: 

## Logs/Screenshots
Paste relevant logs or add screenshots.
```

### Requesting Features

**Template**:
```markdown
## Feature Description
Clear description of the feature.

## Use Case
Why is this feature valuable? What problem does it solve?

## Proposed Implementation
(Optional) How might this be implemented?

## Alternatives Considered
(Optional) Other approaches you've thought about.
```

## Code of Conduct

### Our Standards

**Positive behaviors**:
- Be respectful and inclusive
- Welcome newcomers
- Give and accept constructive feedback
- Focus on what's best for the community
- Show empathy

**Unacceptable behaviors**:
- Harassment or discriminatory language
- Trolling or personal attacks
- Publishing others' private information
- Unprofessional conduct

### Enforcement

Violations may result in:
1. Warning
2. Temporary ban
3. Permanent ban

Report issues to [gtarpenning@gmail.com]

## Questions?

- Open an issue with the "question" label
- Reach out on Twitter: [@gtarpenning](https://twitter.com/gtarpenning)
- Check the documentation first

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

## Recognition

Contributors will be:
- Listed in CHANGELOG
- Credited in releases
- Mentioned in README (for significant contributions)

Thank you for helping make Cursor on Rails better! 🚀
