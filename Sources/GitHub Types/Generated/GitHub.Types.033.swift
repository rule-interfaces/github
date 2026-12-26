public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckSuitePreference: Hashable, Sendable, JSON.Coded {
        public var preferences: GitHub.CheckSuitePreference.Preferences
        public var repository: GitHub.MinimalRepository

        public init(preferences: GitHub.CheckSuitePreference.Preferences, repository: GitHub.MinimalRepository) {
            self.preferences = preferences
            self.repository = repository
        }
    }
}

extension GitHub.CheckSuitePreference.Preferences {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoTriggerChecks: Hashable, Sendable, JSON.Coded {
        public var appId: Int64
        public var setting: Bool

        public init(appId: Int64, setting: Bool) {
            self.appId = appId
            self.setting = setting
        }
    }
}

extension GitHub.CheckSuitePreference {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Preferences: Hashable, Sendable, JSON.Coded {
        public var autoTriggerChecks: [GitHub.CheckSuitePreference.Preferences.AutoTriggerChecks]?

        public init(autoTriggerChecks: [GitHub.CheckSuitePreference.Preferences.AutoTriggerChecks]? = nil) {
            self.autoTriggerChecks = autoTriggerChecks
        }
    }
}
