# Design Principles

1. **One system, multiple surfaces.** Mobile, tablet, desktop admin, and spatial overlays share semantic foundations without forcing identical layouts.
2. **Clarity over decoration.** Hierarchy, readable typography, meaningful whitespace, and clear actions take priority over visual effects.
3. **Accessible by default.** Respect text scaling, contrast, semantics, focus, keyboard interaction, and comfortable touch targets.
4. **Semantic theming.** Components consume theme roles and tokens rather than hard-coded colors or arbitrary spacing.
5. **Composable, not prescriptive.** Components expose child slots and standard Flutter composition patterns.
6. **Predictable states.** Loading, disabled, error, empty, selected, and destructive states have consistent treatment.
7. **Spatial awareness.** AR UI must preserve camera/map legibility, safe areas, and clear distinctions between virtual overlays and physical reality.
8. **No hidden product logic.** The design system renders presentation; applications retain authority over data, permissions, visibility, moderation, and policy.
