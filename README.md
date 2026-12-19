> **Superseded.** This app's screens now live in **Teacher Kit: Plan, Seat, Mark**
> in the `attendance` repo (`RoidNet-Ai/attendance`, package `com.roidnet.attendance`):
> the plan, the seating grid and the marking grid are parts of that one app, over
> one roster. This repo is kept exactly as it was and nothing here is published.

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
