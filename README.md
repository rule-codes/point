# point

Use this package when a fixed-dimension tuple of scalars means a position: a place you can measure from and move to, but never add to another place.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/point", branch: "main")`
- `.product(name: "Point", package: "point")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Point` (library)

## Traits

- `Tagged`
- `Affine`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Point

- `Point` (struct)
