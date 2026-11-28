# Component Guidelines

## Naming
All public component, theme, token, and enum names use the `Jz` prefix: `JzButton`, `JzCard`, `JzTheme`, `JzSpacing`.

## API design
- Use immutable widgets and named constructor parameters.
- Prefer `child`, `leading`, `trailing`, and builder/slot composition over bespoke content models.
- Provide variants and sizes only where they express meaningful semantic differences.
- Keep defaults useful and support standard Flutter constraints.
- Do not duplicate Material widgets without adding a consistent design-system contract.

## Accessibility
- Controls must have labels/semantics and visible focus states.
- Interactive targets should meet at least 48 logical pixels where practical.
- Never use color as the only status signal.
- Preserve text scaling and support keyboard navigation on desktop/web.
- Use tooltips for icon-only controls.

## Theming
Use `JzTheme.light()`, `JzTheme.dark()`, and `Theme.of(context)`. Semantic extensions are available through `JzThemeTokens.of(context)`. Components must respond to the active theme.

## Testing
Test rendering in light and dark themes, interaction callbacks, disabled states, semantics, and constrained layouts. Add golden tests only when they provide stable value.
