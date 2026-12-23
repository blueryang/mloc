import Foundation

enum UsageAnalyticsEvent: String {
    case participationStarted = "RoamControl.Analytics.participationStarted"
    case appActivated = "RoamControl.App.activated"
    case onboardingCompleted = "RoamControl.Onboarding.completed"
    case fixedLocationStarted = "RoamControl.Location.fixedStarted"
    case walkingStarted = "RoamControl.Location.walkingStarted"
    case activeLocationUpdated = "RoamControl.Location.activeUpdated"
}

/// Ryan's build: usage statistics reporting has been removed entirely.
/// This type keeps the original call sites compiling but never stores an
/// identifier and never touches the network.
@MainActor
final class UsageAnalyticsService {
    init(preferences: UserDefaults = .standard) {}

    func recordActivation(enabled: Bool) {}

    func record(_ event: UsageAnalyticsEvent, enabled: Bool) {}

    func revokeLocalIdentity() {}
}
