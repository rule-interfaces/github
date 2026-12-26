public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos.CodeScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiScan: AiScan.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHub.CodeScanningAiScanEnablement
            func update(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.CodeScanningAiScanEnablement
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.AiScan: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeScanning.AiScan.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/ai-scan"
    }
}

extension GitHubContracts5.Repos.CodeScanning.AiScan.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "code-scanning/ai-scan"
        HTTP.Body.json(GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.self)
    }
}

extension GitHubContracts5.Repos.CodeScanning.AiScan {
    public enum Request {}
}

extension GitHubContracts5.Repos.CodeScanning.AiScan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var prScan: GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.PrScan?
        public var repositoryScan: GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.RepositoryScan?
        public var scheduledRepositoryScan: GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.ScheduledRepositoryScan?

        public init(
            prScan: GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.PrScan? = nil,
            repositoryScan: GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.RepositoryScan? = nil,
            scheduledRepositoryScan: GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.ScheduledRepositoryScan? = nil
        ) {
            self.prScan = prScan
            self.repositoryScan = repositoryScan
            self.scheduledRepositoryScan = scheduledRepositoryScan
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.PrScan {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.RepositoryScan {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update.ScheduledRepositoryScan {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update {
    public enum PrScan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update {
    public enum RepositoryScan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHubContracts5.Repos.CodeScanning.AiScan.Request.Update {
    public enum ScheduledRepositoryScan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}
