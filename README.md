> **Superseded by Teacher Kit.** This tool is one of the five tabs in
> Teacher Kit: Plan, Seat, Mark (`com.roidnet.attendance`,
> https://github.com/RoidNet-Ai/attendance), which landed on 2026-12-19.
> The repo is kept as the record of the work, not as an app to build.
>
> The release build and the Codemagic configuration are disabled by extension
> (`.github/workflows/android_release.yml.disabled`, `codemagic.yaml.disabled`),
> so this repo cannot produce a listing.


# Rubric Maker: Marking Grid

Criteria, four bands, a weighted total you can defend

Write the criteria once, give each a weight, and mark on the grid. The app totals the weighted score, keeps the band descriptions you wrote, and exports the grid for students and for the file. Built for a teacher who has to justify a mark: no account, no server, no analytics.

- Package: `com.roidnet.rubricmaker`
- Repo: `rubricmaker`
- Ads and purchases are wired but inert until their ids exist: an empty id
  means no ad is requested and billing stays unconfigured.

## Build

```
flutter pub get
flutter analyze
flutter test
```
