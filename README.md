# rotation

Use this package to describe a rotation in N dimensions without evaluating it: an ordered list of rotations, each in a plane spanned by two coordinate axes.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/rotation", branch: "main")`
- `.product(name: "Rotation", package: "rotation")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Rotation` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Rotation

- `Rotation` (struct)
- `Rotation.Error` (enum)
- `Rotation.Plane` (struct)
