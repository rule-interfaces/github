public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos.CheckSuites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preferences: Preferences.Interface, Sendable {
        public protocol Interface {
            func update(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts5.Repos.CheckSuites.Preferences.Request.Update) async throws(GitHub.Failure) -> GitHub.CheckSuitePreference
        }
    }
}

extension GitHubContracts5.Repos.CheckSuites.Preferences: HTTP.Interface {}

extension GitHubContracts5.Repos.CheckSuites.Preferences.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "check-suites/preferences"
        HTTP.Body.json(GitHubContracts5.Repos.CheckSuites.Preferences.Request.Update.self)
    }
}

extension GitHubContracts5.Repos.CheckSuites.Preferences {
    public enum Request {}
}

extension GitHubContracts5.Repos.CheckSuites.Preferences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var autoTriggerChecks: [GitHubContracts5.Repos.CheckSuites.Preferences.Request.Update.AutoTriggerChecks]?

        public init(autoTriggerChecks: [GitHubContracts5.Repos.CheckSuites.Preferences.Request.Update.AutoTriggerChecks]? = nil) {
            self.autoTriggerChecks = autoTriggerChecks
        }
    }
}

extension GitHubContracts5.Repos.CheckSuites.Preferences.Request.Update {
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
