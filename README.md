# Zeely Flutter Test — All Avatars

The "All avatars" screen from the Figma test task: a grid of avatars you can
filter by Gender, Age and Pose, with a reset button and an empty state for
when nothing matches.

## Stack

- Flutter 3.44.2 / Dart 3.12.2
- `flutter_bloc` — cubits only, no events needed here
- iOS + Android only

## Running it

```bash
flutter pub get
flutter run
```

## Testing

```bash
flutter analyze   
flutter test      # 39 tests
```

## How it's organized

Feature-first, clean architecture:

```
lib/
  core/                     theme
  l10n/                     arb source + generated AppLocalizations
  features/
    avatars/
      domain/                 entities, repository interface, use cases
      data/                   models, mappers, mock data source, repository impl
      presentation/
        cubit/                  AvatarListCubit, FilterCubit
        pages/                  AvatarsPage (DI), AvatarsView (UI)
        widgets/                everything AvatarsView is built from
```

`AvatarModel` (data layer, JSON-shaped) and `Avatar` (the domain entity)
are two separate classes, not one extending the other — `AvatarMapper` is
the only place that translates between them, so a JSON field ever changing
shape can't ripple into domain code.

Two cubits, not one: `AvatarListCubit` just loads the list (sealed state —
initial/loading/success/failure). `FilterCubit` owns both the filter
selection and the filtered result — it doesn't import `AvatarListCubit`,
but a `BlocListener` in the view forwards the loaded list into it via
`setAvatars()`, and it re-runs `FilterAvatarsUseCase` itself whenever the
list or the selection changes. Point of that: the view never touches a use
case directly, it just renders whatever state either cubit hands it.

`GetAvatarsUseCase` is basically a pass-through to the repository — probably
overkill for something this simple, but it keeps the cubit decoupled from
the repository interface, so I left it in.

## The collapsing header

This wasn't in the Figma file — I added Slivers because it looks nicer and frees
up extra space for the actual content once you scroll. Trade-off is it makes
the code a bit more complicated.

## Filter logic

The task doesn't spell out the exact matching rule, so I went with the usual
convention: OR within a category (Men + Women matches either), AND across
categories. That's also what makes the empty state reachable at all.

## Mock data

24 avatars, deliberately not covering every gender/age/pose combo so the
empty state is actually reachable.

## Localization

Only `en` is filled in, since that's all this needs. The setup's there for
more languages later — just add `lib/l10n/app_xx.arb` and rerun
`flutter gen-l10n`; nothing else changes.

## Worth knowing

Added a basic error/retry state for failed loads even though it's not in
the Figma file — didn't want a failed load to just sit on a spinner.

## Tests

Unit tests for the domain logic (filter matching, age bucketing), the data
layer (model parsing, repository), and both cubits. Widget tests cover the
full screen: loading, the grid, opening a filter bottom sheet and applying it,
resetting, hitting the empty state, and the error state.
