# Clicker

Clicker is a sample application of [SwiftDuet](https://github.com/SwiftDuet/SwiftDuet): a window that shows a counter and its stride, and a tool window below it with the buttons that count up and down. Its frontend is plain HTML and JavaScript, and `sdgen` generates the JavaScript of each window, which the repository commits.

It depends on SwiftDuet with the `ApplePrivateAPIs` trait, which uses Apple's private APIs, so it can't go to the App Store.

## Structure

```text
README.md
Package.swift
Distribute.yaml                  the profiles of sdbundler, for macOS, Windows and Linux
Artwork/Icon/                    the application's icon, Icon.svg, and Icon.png made from it
Distributables/                  where sdbundler puts what it makes (not committed)
.github/workflows/Distribute.yml CI: makes the distributables of the Mac, Windows and Linux profiles, as zips
Documentation/
Sources/Clicker/                 the application
Sources/Clicker/Frontend/        the pages, which the application uses by bundle, and the JavaScript that sdgen generates
Sources/SDBundlerMailbox/        receives the identity that sdbundler writes in AppIdentity.swift
Tests/ClickerTests/
Scripts/                         see Scripts/README.md
```

The organisation follows SwiftDuet's [model project organisation](https://github.com/SwiftDuet/CreateAppAssistant/blob/main/Documentation/ModelProjectOrganization.md).
