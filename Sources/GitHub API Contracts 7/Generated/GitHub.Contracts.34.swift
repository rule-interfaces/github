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

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DryRuns: DryRuns.Interface, Sendable {
        public protocol Interface {
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Reply.Create
            func get(owner: Swift.String, repo: Swift.String, dryRunId: Int64) async throws(GitHub.Failure) -> GitHub.SecretScanningCustomPatternBulkDryRunStatus
            func delete(owner: Swift.String, repo: Swift.String, dryRunId: Int64) async throws(GitHub.Failure) -> GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Reply.Delete
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns: HTTP.Interface {}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "secret-scanning/custom-patterns/dry-runs"
        HTTP.Body.json(GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Request.Create.self)
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "secret-scanning/custom-patterns/dry-runs"
        \.dryRunId
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "repos"
        \.owner
        \.repo
        "secret-scanning/custom-patterns/dry-runs"
        \.dryRunId
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns {
    public enum Request {}
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var patterns: [GitHub.SecretScanningCustomPatternToDryRun]

        public init(patterns: [GitHub.SecretScanningCustomPatternToDryRun]) {
            self.patterns = patterns
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns {
    public enum Reply {}
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dryRunId: Int64

        public init(dryRunId: Int64) {
            self.dryRunId = dryRunId
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var dryRunId: Int64
        public let status: GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Reply.Delete.Status

        public init(dryRunId: Int64) {
            self.dryRunId = dryRunId
            self.status = .cancelling
        }

        private init(dryRunId: Int64, status: GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Reply.Delete.Status) {
            self.dryRunId = dryRunId
            self.status = status
        }
    }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Reply.Delete.Status {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.SecretScanning.CustomPatterns.DryRuns.Reply.Delete {
    public enum Status: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancelling
    }
}
