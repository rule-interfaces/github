public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts5.Repos.CodeScanning.Codeql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VariantAnalyses: VariantAnalyses.Interface, Sendable {
        public protocol Interface {
            var repos: GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Repos { get }
            func create(
                owner: Swift.String,
                repo: Swift.String,
                _ request: GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.CodeScanningVariantAnalysis
            func get(owner: Swift.String, repo: Swift.String, codeqlVariantAnalysisId: Int64) async throws(GitHub.Failure) -> GitHub.CodeScanningVariantAnalysis
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "code-scanning/codeql/variant-analyses"
        HTTP.Body.json(GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Request.Create.self)
    }
}

extension GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/codeql/variant-analyses"
        \.codeqlVariantAnalysisId
    }
}

extension GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses {
    public enum Request {}
}

extension GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var language: GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Request.Create.Language
        public var queryPack: Swift.String
        public var repositories: [Swift.String]?
        public var repositoryLists: [Swift.String]?
        public var repositoryOwners: [Swift.String]?

        public init(
            language: GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Request.Create.Language,
            queryPack: Swift.String,
            repositories: [Swift.String]? = nil,
            repositoryLists: [Swift.String]? = nil,
            repositoryOwners: [Swift.String]? = nil
        ) {
            self.language = language
            self.queryPack = queryPack
            self.repositories = repositories
            self.repositoryLists = repositoryLists
            self.repositoryOwners = repositoryOwners
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Request.Create.Language {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "actions": .actions
            case "cpp": .cpp
            case "csharp": .csharp
            case "go": .go
            case "java": .java
            case "javascript": .javascript
            case "python": .python
            case "ruby": .ruby
            case "rust": .rust
            case "swift": .swift
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .actions: "actions"
        case .cpp: "cpp"
        case .csharp: "csharp"
        case .go: "go"
        case .java: "java"
        case .javascript: "javascript"
        case .python: "python"
        case .ruby: "ruby"
        case .rust: "rust"
        case .swift: "swift"
        case .other(let value): value
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Codeql.VariantAnalyses.Request.Create {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actions
        case cpp
        case csharp
        case go
        case java
        case javascript
        case python
        case ruby
        case rust
        case swift
        case other(Swift.String)
    }
}
