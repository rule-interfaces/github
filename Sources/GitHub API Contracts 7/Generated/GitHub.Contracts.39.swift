public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos.SecurityAdvisories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reports: Reports.Interface, Sendable {
        public protocol Interface {
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create) async throws(GitHub.Failure) -> GitHub.RepositoryAdvisory
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Reports: HTTP.Interface {}

extension GitHubContracts7.Repos.SecurityAdvisories.Reports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "security-advisories/reports"
        HTTP.Body.json(GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.self)
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Reports {
    public enum Request {}
}

extension GitHubContracts7.Repos.SecurityAdvisories.Reports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var summary: Swift.String
        public var description: Swift.String
        public var vulnerabilities: [GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Vulnerabilities]?
        public var cweIds: [Swift.String]?
        public var severity: GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Severity?
        public var cvssVectorString: Swift.String?
        public var startPrivateFork: Bool?

        public init(
            summary: Swift.String,
            description: Swift.String,
            vulnerabilities: [GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Vulnerabilities]? = nil,
            cweIds: [Swift.String]? = nil,
            severity: GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Severity? = nil,
            cvssVectorString: Swift.String? = nil,
            startPrivateFork: Bool? = nil
        ) {
            self.summary = summary
            self.description = description
            self.vulnerabilities = vulnerabilities
            self.cweIds = cweIds
            self.severity = severity
            self.cvssVectorString = cvssVectorString
            self.startPrivateFork = startPrivateFork
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Vulnerabilities.Package.Ecosystem {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "rubygems": .rubygems
            case "npm": .npm
            case "pip": .pip
            case "maven": .maven
            case "nuget": .nuget
            case "composer": .composer
            case "go": .go
            case "rust": .rust
            case "erlang": .erlang
            case "actions": .actions
            case "pub": .pub
            case "other": .other
            case "swift": .swift
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .rubygems: "rubygems"
        case .npm: "npm"
        case .pip: "pip"
        case .maven: "maven"
        case .nuget: "nuget"
        case .composer: "composer"
        case .go: "go"
        case .rust: "rust"
        case .erlang: "erlang"
        case .actions: "actions"
        case .pub: "pub"
        case .other: "other"
        case .swift: "swift"
        case .otherValue(let value): value
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Vulnerabilities.Package {
    public enum Ecosystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rubygems
        case npm
        case pip
        case maven
        case nuget
        case composer
        case go
        case rust
        case erlang
        case actions
        case pub
        case other
        case swift
        case otherValue(Swift.String)
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Vulnerabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Package: Hashable, Sendable, JSON.Coded {
        public var ecosystem: GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Vulnerabilities.Package.Ecosystem
        public var name: Swift.String?

        public init(ecosystem: GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Vulnerabilities.Package.Ecosystem, name: Swift.String? = nil) {
            self.ecosystem = ecosystem
            self.name = name
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Severity {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "high": .high
            case "medium": .medium
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .critical: "critical"
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vulnerabilities: Hashable, Sendable, JSON.Coded {
        public var package: GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Vulnerabilities.Package
        public var vulnerableVersionRange: Swift.String?
        public var patchedVersions: Swift.String?
        public var vulnerableFunctions: [Swift.String]?

        public init(
            package: GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create.Vulnerabilities.Package,
            vulnerableVersionRange: Swift.String? = nil,
            patchedVersions: Swift.String? = nil,
            vulnerableFunctions: [Swift.String]? = nil
        ) {
            self.package = package
            self.vulnerableVersionRange = vulnerableVersionRange
            self.patchedVersions = patchedVersions
            self.vulnerableFunctions = vulnerableFunctions
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Reports.Request.Create {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case other(Swift.String)
    }
}
