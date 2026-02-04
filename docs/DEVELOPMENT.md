# 🛠️ Development Guide

## Contributing

Thanks for your interest in contributing to OpenClaw Token Saver!

## Development Setup

### Prerequisites

- Node.js >= 22
- OpenClaw >= 2026.2.2
- Git
- Basic knowledge of TypeScript and OpenClaw plugins

### Local Development

1. **Fork and clone:**
```bash
git clone https://github.com/your-username/openclaw-token-saver.git
cd openclaw-token-saver
```

2. **Install in development mode:**
```bash
# Link plugin for development
ln -s $(pwd)/plugin/token-modes ~/.openclaw/extensions/token-modes

# Link profiles
ln -s $(pwd)/profiles/* ~/.openclaw/profiles/

# Enable plugin
openclaw plugins enable token-modes
openclaw gateway restart
```

3. **Make changes:**
Edit files in `plugin/token-modes/` or `profiles/`

4. **Test changes:**
```bash
# Reload gateway to test
openclaw gateway restart

# Test commands
openclaw modos
openclaw ahorro
```

5. **Verify:**
```bash
./scripts/verify.sh
```

## Project Structure

```
openclaw-token-saver/
├── plugin/
│   └── token-modes/
│       ├── index.ts              # Main plugin code
│       └── openclaw.plugin.json  # Plugin manifest
├── profiles/
│   ├── ahorro.json              # AHORRO mode config
│   ├── normal.json              # NORMAL mode config
│   ├── turbo.json               # TURBO mode config
│   └── ultra.json               # ULTRA mode config
├── docs/
│   ├── GUIDE.md                 # User guide
│   ├── COMPARISON.md            # Mode comparison
│   ├── FAQ.md                   # FAQ
│   └── DEVELOPMENT.md           # This file
├── scripts/
│   └── verify.sh                # Verification script
├── install.sh                   # Installation script
├── uninstall.sh                 # Uninstallation script
├── README.md                    # Main readme
├── LICENSE                      # MIT License
└── CHANGELOG.md                 # Version history
```

## Plugin Architecture

### index.ts

The main plugin file registers CLI commands using OpenClaw's plugin API:

```typescript
export function activate(api: OpenClawPluginApi) {
  api.registerCli(
    ({ program }) => {
      program
        .command("ahorro")
        .description("Switch to AHORRO mode")
        .action(async () => {
          await applyProfile("ahorro", "ahorro.json");
        });
    },
    { commands: ["ahorro", "normal", "turbo", "ultra", "modos"] }
  );
}
```

### Profile Structure

Profiles are JSON files that get merged with `~/.openclaw/openclaw.json`:

```json
{
  "agents": {
    "defaults": {
      "model": {
        "primary": "anthropic/claude-3-5-haiku-20241022"
      },
      "thinkingDefault": "off",
      "contextTokens": 100000,
      "contextPruning": {
        "mode": "cache-ttl",
        "ttl": "10m",
        "keepLastAssistants": 2,
        "softTrimRatio": 0.5
      }
    }
  }
}
```

## Adding a New Mode

1. **Create profile:**
```bash
cp profiles/ahorro.json profiles/mymode.json
```

2. **Edit configuration:**
```json
{
  "agents": {
    "defaults": {
      "model": {
        "primary": "anthropic/claude-sonnet-4-5-20250929"
      },
      "thinkingDefault": "low",
      "contextTokens": 120000
    }
  }
}
```

3. **Add CLI command:**

Edit `plugin/token-modes/index.ts`:

```typescript
program
  .command("mymode")
  .description("🎨 My custom mode")
  .action(async () => {
    await applyProfile("mymode", "mymode.json");
  });
```

4. **Update metadata:**

Add to `{ commands: [..., "mymode"] }` in registerCli.

5. **Update docs:**
- Add to README.md comparison table
- Add to COMPARISON.md
- Add to docs/GUIDE.md

6. **Test:**
```bash
openclaw gateway restart
openclaw mymode
```

## Testing

### Manual Testing

```bash
# Test all modes
openclaw ultra
openclaw ahorro
openclaw normal
openclaw turbo

# Verify config changes
openclaw config get agents.defaults.model.primary

# Check logs
openclaw logs --follow
```

### Automated Verification

```bash
./scripts/verify.sh
```

## Code Style

- TypeScript with strict mode
- ESLint + Prettier (coming soon)
- Clear comments for complex logic
- Error handling for all external commands

## Pull Request Process

1. **Fork** the repository
2. **Create** a feature branch
   ```bash
   git checkout -b feature/my-feature
   ```
3. **Make** your changes
4. **Test** thoroughly
5. **Update** documentation if needed
6. **Commit** with clear messages
   ```bash
   git commit -m "feat: add custom mode support"
   ```
7. **Push** to your fork
   ```bash
   git push origin feature/my-feature
   ```
8. **Open** a Pull Request

### Commit Message Format

Follow [Conventional Commits](https://www.conventionalcommits.org/):

- `feat:` New feature
- `fix:` Bug fix
- `docs:` Documentation changes
- `chore:` Maintenance tasks
- `refactor:` Code refactoring

Examples:
- `feat: add GPT-4 support`
- `fix: profile merge not preserving arrays`
- `docs: update installation guide`

## Release Process

1. Update CHANGELOG.md
2. Bump version in openclaw.plugin.json
3. Create git tag: `git tag v1.1.0`
4. Push tag: `git push origin v1.1.0`
5. Create GitHub release

## Troubleshooting Development

### Plugin not loading

```bash
# Check plugin status
openclaw plugins list | grep token-modes

# Re-enable
openclaw plugins disable token-modes
openclaw plugins enable token-modes
openclaw gateway restart
```

### Changes not reflecting

```bash
# Hard restart
openclaw gateway stop
openclaw gateway start
```

### TypeScript errors

```bash
# Check OpenClaw types
npm ls openclaw

# Reinstall if needed
npm install -g openclaw@latest
```

## Resources

- [OpenClaw Plugin SDK](https://docs.openclaw.ai/plugins)
- [OpenClaw CLI Reference](https://docs.openclaw.ai/cli)
- [TypeScript Handbook](https://www.typescriptlang.org/docs/)

## Questions?

- Open an [issue](https://github.com/tu-usuario/openclaw-token-saver/issues)
- Join [OpenClaw Discord](https://discord.gg/openclaw)

## License

By contributing, you agree that your contributions will be licensed under the MIT License.
