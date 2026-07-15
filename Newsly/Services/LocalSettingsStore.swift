//
//  LocalSettingsStore.swift
//  Newsly
//

import UIKit

final class LocalSettingsStore {
    static let shared = LocalSettingsStore()

    private let defaults = UserDefaults.standard
    private let onboardingKey = "hasCompletedOnboarding"
    private let darkModeKey = "darkModeEnabled"
    private let textSizeKey = "preferredTextSize"

    var hasCompletedOnboarding: Bool {
        get { defaults.bool(forKey: onboardingKey) }
        set { defaults.set(newValue, forKey: onboardingKey) }
    }

    var isDarkModeEnabled: Bool {
        get { defaults.bool(forKey: darkModeKey) }
        set {
            defaults.set(newValue, forKey: darkModeKey)
            applyAppearance()
        }
    }

    var preferredTextSize: String {
        get { defaults.string(forKey: textSizeKey) ?? "Medium" }
        set { defaults.set(newValue, forKey: textSizeKey) }
    }

    func applyAppearance() {
        let style: UIUserInterfaceStyle = isDarkModeEnabled ? .dark : .light
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .forEach { $0.overrideUserInterfaceStyle = style }
    }
}
