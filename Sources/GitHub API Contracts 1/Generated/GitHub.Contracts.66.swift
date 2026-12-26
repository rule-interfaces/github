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

extension GitHubContracts1.Orgs.CodeScanning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiScan: AiScan.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String) async throws(GitHub.Failure) -> GitHub.CodeScanningAiScanOrgSettings
            func update(org: Swift.String, _ request: GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update) async throws(GitHub.Failure) -> GitHub.CodeScanningAiScanOrgSettings
        }
    }
}

extension GitHubContracts1.Orgs.CodeScanning.AiScan: HTTP.Interface {}

extension GitHubContracts1.Orgs.CodeScanning.AiScan.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "code-scanning/ai-scan"
    }
}

extension GitHubContracts1.Orgs.CodeScanning.AiScan.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "code-scanning/ai-scan"
        HTTP.Body.json(GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update.self)
    }
}

extension GitHubContracts1.Orgs.CodeScanning.AiScan {
    public enum Request {}
}

extension GitHubContracts1.Orgs.CodeScanning.AiScan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var prScan: GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update.PrScan?
        public var repositoryScan: GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update.RepositoryScan?

        public init(prScan: GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update.PrScan? = nil, repositoryScan: GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update.RepositoryScan? = nil) {
            self.prScan = prScan
            self.repositoryScan = repositoryScan
        }
    }
}

extension GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update.PrScan {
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

extension GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update.RepositoryScan {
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

extension GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update {
    public enum PrScan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}

extension GitHubContracts1.Orgs.CodeScanning.AiScan.Request.Update {
    public enum RepositoryScan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(Swift.String)
    }
}
