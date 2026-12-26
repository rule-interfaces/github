public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts7.Repos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityAdvisories: SecurityAdvisories.Interface, Sendable {
        public protocol Interface {
            var reports: GitHubContracts7.Repos.SecurityAdvisories.Reports { get }
            var comments: GitHubContracts7.Repos.SecurityAdvisories.Comments { get }
            func list(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery) async throws(GitHub.Failure) -> [GitHub.RepositoryAdvisory]
            func create(owner: Swift.String, repo: Swift.String, _ request: GitHubContracts7.Repos.SecurityAdvisories.Request.Create) async throws(GitHub.Failure) -> GitHub.RepositoryAdvisory
            func get(owner: Swift.String, repo: Swift.String, ghsaId: Swift.String) async throws(GitHub.Failure) -> GitHub.RepositoryAdvisory
            func update(
                owner: Swift.String,
                repo: Swift.String,
                ghsaId: Swift.String,
                _ request: GitHubContracts7.Repos.SecurityAdvisories.Request.Update
            ) async throws(GitHub.Failure) -> GitHub.RepositoryAdvisory
            func cve(owner: Swift.String, repo: Swift.String, ghsaId: Swift.String) async throws(GitHub.Failure) -> JSON
            func forks(owner: Swift.String, repo: Swift.String, ghsaId: Swift.String) async throws(GitHub.Failure) -> GitHub.FullRepository
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories: HTTP.Interface {}

extension GitHubContracts7.Repos.SecurityAdvisories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "security-advisories"
        HTTP.Query.form(GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.self)
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "security-advisories"
        HTTP.Body.json(GitHubContracts7.Repos.SecurityAdvisories.Request.Create.self)
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "security-advisories"
        \.ghsaId
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "repos"
        \.owner
        \.repo
        "security-advisories"
        \.ghsaId
        HTTP.Body.json(GitHubContracts7.Repos.SecurityAdvisories.Request.Update.self)
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Cve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "security-advisories"
        \.ghsaId
        "cve"
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Forks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "security-advisories"
        \.ghsaId
        "forks"
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories {
    public enum Request {}
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var direction: GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.Direction?
        public var sort: GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.Sort?
        public var before: Swift.String?
        public var after: Swift.String?
        public var perPage: Int64?
        public var state: GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.State?

        public init(
            direction: GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.Direction? = nil,
            sort: GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.Sort? = nil,
            before: Swift.String? = nil,
            after: Swift.String? = nil,
            perPage: Int64? = nil,
            state: GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.State? = nil
        ) {
            self.direction = direction
            self.sort = sort
            self.before = before
            self.after = after
            self.perPage = perPage
            self.state = state
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var summary: Swift.String
        public var description: Swift.String
        public var vulnerabilities: [GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Vulnerabilities]
        public var cveId: Swift.String?
        public var cweIds: [Swift.String]?
        public var credits: [GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Credits]?
        public var severity: GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Severity?
        public var cvssVectorString: Swift.String?
        public var startPrivateFork: Bool?

        public init(
            summary: Swift.String,
            description: Swift.String,
            vulnerabilities: [GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Vulnerabilities],
            cveId: Swift.String? = nil,
            cweIds: [Swift.String]? = nil,
            credits: [GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Credits]? = nil,
            severity: GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Severity? = nil,
            cvssVectorString: Swift.String? = nil,
            startPrivateFork: Bool? = nil
        ) {
            self.summary = summary
            self.description = description
            self.vulnerabilities = vulnerabilities
            self.cveId = cveId
            self.cweIds = cweIds
            self.credits = credits
            self.severity = severity
            self.cvssVectorString = cvssVectorString
            self.startPrivateFork = startPrivateFork
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var summary: Swift.String?
        public var description: Swift.String?
        public var cveId: Swift.String?
        public var vulnerabilities: [GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Vulnerabilities]?
        public var cweIds: [Swift.String]?
        public var credits: [GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Credits]?
        public var severity: GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Severity?
        public var cvssVectorString: Swift.String?
        public var state: GitHubContracts7.Repos.SecurityAdvisories.Request.Update.State?
        public var collaboratingUsers: [Swift.String]?
        public var collaboratingTeams: [Swift.String]?

        public init(
            summary: Swift.String? = nil,
            description: Swift.String? = nil,
            cveId: Swift.String? = nil,
            vulnerabilities: [GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Vulnerabilities]? = nil,
            cweIds: [Swift.String]? = nil,
            credits: [GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Credits]? = nil,
            severity: GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Severity? = nil,
            cvssVectorString: Swift.String? = nil,
            state: GitHubContracts7.Repos.SecurityAdvisories.Request.Update.State? = nil,
            collaboratingUsers: [Swift.String]? = nil,
            collaboratingTeams: [Swift.String]? = nil
        ) {
            self.summary = summary
            self.description = description
            self.cveId = cveId
            self.vulnerabilities = vulnerabilities
            self.cweIds = cweIds
            self.credits = credits
            self.severity = severity
            self.cvssVectorString = cvssVectorString
            self.state = state
            self.collaboratingUsers = collaboratingUsers
            self.collaboratingTeams = collaboratingTeams
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.Direction {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.Sort {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery.State {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery {
    public enum Direction: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery {
    public enum Sort: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case created
        case updated
        case published
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.ListQuery {
    public enum State: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case triage
        case draft
        case published
        case closed
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Vulnerabilities.Package.Ecosystem {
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

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Vulnerabilities.Package {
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

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Vulnerabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Package: Hashable, Sendable, JSON.Coded {
        public var ecosystem: GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Vulnerabilities.Package.Ecosystem
        public var name: Swift.String?

        public init(ecosystem: GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Vulnerabilities.Package.Ecosystem, name: Swift.String? = nil) {
            self.ecosystem = ecosystem
            self.name = name
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Credits.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "analyst": .analyst
            case "finder": .finder
            case "reporter": .reporter
            case "coordinator": .coordinator
            case "remediation_developer": .remediationDeveloper
            case "remediation_reviewer": .remediationReviewer
            case "remediation_verifier": .remediationVerifier
            case "tool": .tool
            case "sponsor": .sponsor
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .analyst: "analyst"
        case .finder: "finder"
        case .reporter: "reporter"
        case .coordinator: "coordinator"
        case .remediationDeveloper: "remediation_developer"
        case .remediationReviewer: "remediation_reviewer"
        case .remediationVerifier: "remediation_verifier"
        case .tool: "tool"
        case .sponsor: "sponsor"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Credits {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case analyst
        case finder
        case reporter
        case coordinator
        case remediationDeveloper
        case remediationReviewer
        case remediationVerifier
        case tool
        case sponsor
        case other
        case otherValue(Swift.String)
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Severity {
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

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vulnerabilities: Hashable, Sendable, JSON.Coded {
        public var package: GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Vulnerabilities.Package
        public var vulnerableVersionRange: Swift.String?
        public var patchedVersions: Swift.String?
        public var vulnerableFunctions: [Swift.String]?

        public init(
            package: GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Vulnerabilities.Package,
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

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credits: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var type: GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Credits.TypeValue

        public init(login: Swift.String, type: GitHubContracts7.Repos.SecurityAdvisories.Request.Create.Credits.TypeValue) {
            self.login = login
            self.type = type
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Create {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Vulnerabilities.Package.Ecosystem {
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

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Vulnerabilities.Package {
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

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Vulnerabilities {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Package: Hashable, Sendable, JSON.Coded {
        public var ecosystem: GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Vulnerabilities.Package.Ecosystem
        public var name: Swift.String?

        public init(ecosystem: GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Vulnerabilities.Package.Ecosystem, name: Swift.String? = nil) {
            self.ecosystem = ecosystem
            self.name = name
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Credits.TypeValue {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "analyst": .analyst
            case "finder": .finder
            case "reporter": .reporter
            case "coordinator": .coordinator
            case "remediation_developer": .remediationDeveloper
            case "remediation_reviewer": .remediationReviewer
            case "remediation_verifier": .remediationVerifier
            case "tool": .tool
            case "sponsor": .sponsor
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .analyst: "analyst"
        case .finder: "finder"
        case .reporter: "reporter"
        case .coordinator: "coordinator"
        case .remediationDeveloper: "remediation_developer"
        case .remediationReviewer: "remediation_reviewer"
        case .remediationVerifier: "remediation_verifier"
        case .tool: "tool"
        case .sponsor: "sponsor"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Credits {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case analyst
        case finder
        case reporter
        case coordinator
        case remediationDeveloper
        case remediationReviewer
        case remediationVerifier
        case tool
        case sponsor
        case other
        case otherValue(Swift.String)
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Severity {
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

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Update.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "published": .published
            case "closed": .closed
            case "draft": .draft
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .published: "published"
        case .closed: "closed"
        case .draft: "draft"
        case .other(let value): value
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vulnerabilities: Hashable, Sendable, JSON.Coded {
        public var package: GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Vulnerabilities.Package
        public var vulnerableVersionRange: Swift.String?
        public var patchedVersions: Swift.String?
        public var vulnerableFunctions: [Swift.String]?

        public init(
            package: GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Vulnerabilities.Package,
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

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credits: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var type: GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Credits.TypeValue

        public init(login: Swift.String, type: GitHubContracts7.Repos.SecurityAdvisories.Request.Update.Credits.TypeValue) {
            self.login = login
            self.type = type
        }
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Update {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case other(Swift.String)
    }
}

extension GitHubContracts7.Repos.SecurityAdvisories.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case closed
        case draft
        case other(Swift.String)
    }
}
