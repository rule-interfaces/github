public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos.SecretScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PushProtectionBypasses: PushProtectionBypasses.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.SecretScanningPushProtectionBypass
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses: HTTP.Interface {}

extension GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "secret-scanning/push-protection-bypasses"
        HTTP.Body.json(GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses.Request.Create.self)
    }
}

extension GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses {
    public enum Request {}
}

extension GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var reason: GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses.Request.Create.Reason
        public var placeholderId: Swift.String

        public init(reason: GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses.Request.Create.Reason, placeholderId: Swift.String) {
            self.reason = reason
            self.placeholderId = placeholderId
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses.Request.Create.Reason {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "false_positive": .falsePositive
            case "used_in_tests": .usedInTests
            case "will_fix_later": .willFixLater
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .falsePositive: "false_positive"
        case .usedInTests: "used_in_tests"
        case .willFixLater: "will_fix_later"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.PushProtectionBypasses.Request.Create {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case falsePositive
        case usedInTests
        case willFixLater
        case other(Swift.String)
    }
}
