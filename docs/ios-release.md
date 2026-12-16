# Releasing the iOS app

## Workflows

| Workflow | Runs when | What it does |
| --- | --- | --- |
| iOS CI | Pull request, or push to `ios-build` | Expo checks, iOS bundle, API tests |
| iOS simulator build | Native dependencies or app config change | Compiles the app on a macOS runner and uploads it |
| iOS release | A release tag is pushed | Builds on Expo (EAS) and sends to TestFlight |

## Release

```bash
git tag ios-beta-1
git push origin ios-beta-1
```

`ios-beta-<n>` builds against staging. `ios-v<x.y.z>` builds against production.
Each tag gets a GitHub release with notes. The build finishes on Expo, so check
there for its result; a green workflow only means the build was queued.

## One-time setup (not done yet)

1. Apple Developer organisation account for Kind, and an app in App Store Connect
   with bundle ID `app.kind.health`.
2. Expo account for Kind, then run `npx eas-cli init` in `apps/mobile` and commit
   the project ID it adds.
3. Run `npx eas-cli credentials` in `apps/mobile` to store the signing
   credentials and an App Store Connect API key.
4. In Expo, set `EXPO_PUBLIC_API_URL` for the `preview` and `production`
   environments.
5. Add the app's App Store Connect ID as `ascAppId` under both `submit` profiles
   in `apps/mobile/eas.json`.
6. Add an `EXPO_TOKEN` secret to the GitHub repository.
