# Showcase and Adoption Plan

## Showcase
The runnable example lives at `packages/jezaku_ds/example`. It is the visual review surface for core tokens and components and should demonstrate light/dark themes, component variants, disabled/loading states, input behavior, and composition.

Run it with:

```bash
cd packages/jezaku_ds/example
flutter pub get
flutter run
```

## Adoption sequence
1. Review component visuals and accessibility in the showcase.
2. Validate package SDK compatibility and CI.
3. Integrate into one representative screen in the Jezaku end-user app.
4. Integrate into one representative admin screen.
5. Compare both experiences and refine shared tokens without forcing identical layouts.
6. Migrate additional screens incrementally.

## Dependency strategy
During early development, use a Git dependency pinned to a reviewed tag or commit, or a local path dependency in a coordinated workspace. Do not rely on a floating branch for production. Publish a stable package only after public APIs and compatibility are established.

## Release policy
- Pre-1.0: APIs may evolve; document breaking changes.
- 1.0: require app and admin adoption, passing CI, accessibility review, and migration notes.
- Future `jezaku_ds_ar`: optional extension package, dependent on core and isolated from ARCore engine lifecycle.
