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

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Defaults: Defaults.Interface, Sendable {
        public protocol Interface {
            func list(enterprise: Swift.String) async throws(GitHub.Failure) -> [GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply.List]
            func replace(
                enterprise: Swift.String,
                configurationId: Int64,
                _ request: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Request.Replace
            ) async throws(GitHub.Failure) -> GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply.Replace
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults: HTTP.Interface {}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "enterprises"
        \.enterprise
        "code-security/configurations/defaults"
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "enterprises"
        \.enterprise
        "code-security/configurations"
        \.configurationId
        "defaults"
        HTTP.Body.json(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Request.Replace.self)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults {
    public enum Request {}
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultForNewRepos: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Request.Replace.DefaultForNewRepos?

        public init(defaultForNewRepos: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Request.Replace.DefaultForNewRepos? = nil) {
            self.defaultForNewRepos = defaultForNewRepos
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults {
    public enum Reply {}
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var defaultForNewRepos: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply.List.DefaultForNewRepos?
        public var configuration: GitHub.CodeSecurityConfiguration?

        public init(
            defaultForNewRepos: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply.List.DefaultForNewRepos? = nil,
            configuration: GitHub.CodeSecurityConfiguration? = nil
        ) {
            self.defaultForNewRepos = defaultForNewRepos
            self.configuration = configuration
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultForNewRepos: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply.Replace.DefaultForNewRepos?
        public var configuration: GitHub.CodeSecurityConfiguration?

        public init(
            defaultForNewRepos: GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply.Replace.DefaultForNewRepos? = nil,
            configuration: GitHub.CodeSecurityConfiguration? = nil
        ) {
            self.defaultForNewRepos = defaultForNewRepos
            self.configuration = configuration
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply.List.DefaultForNewRepos {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "private_and_internal": .privateAndInternal
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`public`: "public"
        case .privateAndInternal: "private_and_internal"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply.List {
    public enum DefaultForNewRepos: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case privateAndInternal
        case all
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Request.Replace.DefaultForNewRepos {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "private_and_internal": .privateAndInternal
            case "public": .`public`
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .privateAndInternal: "private_and_internal"
        case .`public`: "public"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Request.Replace {
    public enum DefaultForNewRepos: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case privateAndInternal
        case `public`
        case other(Swift.String)
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply.Replace.DefaultForNewRepos {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "private_and_internal": .privateAndInternal
            case "public": .`public`
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .privateAndInternal: "private_and_internal"
        case .`public`: "public"
        case .other(let value): value
        }
    }
}

extension GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Reply.Replace {
    public enum DefaultForNewRepos: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case privateAndInternal
        case `public`
        case other(Swift.String)
    }
}
