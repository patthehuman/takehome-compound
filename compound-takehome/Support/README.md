# Compound Advisor Dashboard (UIKit)

**Requirements**: Xcode 15+, iOS 17 simulator.

## Run
1) File → New → Project → iOS App (Storyboard or SwiftUI interface is fine).
2) Delete template AppDelegate/SceneDelegate/ViewController files.
3) Add folders/files from this repository to match the tree.
4) Add the three JSON files under `Resources/JSON/` and **check the App target** in the File Inspector.
5) Build & Run (iPhone 15 Pro recommended).

## Tests
- Add a new **Unit Testing Bundle** target named `CompoundAdvisorDashboardTests`.
- Add the two test files under `Tests/` to the test target.
- Also add copies of the JSON files to the **test target** (check the test target in File Inspector) so tests can load them.
- Product → Test (⌘U).

## Features
- Advisors list: Accounts count + Total AUM
- Drilldown: Advisors → Accounts → Holdings
- Sort: Name or AUM (segmented control)
- Filter: Search by advisor name
- Mapping: `Account.repId` matches any `Advisor.custodians.repId`

## Assumptions
- An account belongs to an advisor if **any** custodian repId matches the account.repId.
- AUM = Σ (holding.units × holding.unitPrice) aggregated per account then per advisor.
- Security catalog is optional for UI.

## TODO / Next
- Replace mock data with URLSession; add loading/error/empty states.
- Diffable data sources; pull-to-refresh.
- Accessibility (Dynamic Type, VoiceOver).
- Persist last sort/filter; consider Core Data as scale grows.
- Add snapshots/UI tests.
