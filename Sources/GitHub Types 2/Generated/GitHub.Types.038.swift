public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationProgrammaticAccessGrantRequest: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var owner: GitHub.SimpleUser
        public var repositorySelection: GitHub.OrganizationProgrammaticAccessGrantRequest.RepositorySelection
        public var repositoriesUrl: Swift.String
        public var permissions: GitHub.OrganizationProgrammaticAccessGrantRequest.Permissions
        public var createdAt: Swift.String
        public var tokenId: Int64
        public var tokenName: Swift.String
        public var tokenExpired: Bool
        public var reason: Swift.String?
        public var tokenExpiresAt: Swift.String?
        public var tokenLastUsedAt: Swift.String?

        public init(
            id: Int64,
            owner: GitHub.SimpleUser,
            repositorySelection: GitHub.OrganizationProgrammaticAccessGrantRequest.RepositorySelection,
            repositoriesUrl: Swift.String,
            permissions: GitHub.OrganizationProgrammaticAccessGrantRequest.Permissions,
            createdAt: Swift.String,
            tokenId: Int64,
            tokenName: Swift.String,
            tokenExpired: Bool,
            reason: Swift.String? = nil,
            tokenExpiresAt: Swift.String? = nil,
            tokenLastUsedAt: Swift.String? = nil
        ) {
            self.id = id
            self.owner = owner
            self.repositorySelection = repositorySelection
            self.repositoriesUrl = repositoriesUrl
            self.permissions = permissions
            self.createdAt = createdAt
            self.tokenId = tokenId
            self.tokenName = tokenName
            self.tokenExpired = tokenExpired
            self.reason = reason
            self.tokenExpiresAt = tokenExpiresAt
            self.tokenLastUsedAt = tokenLastUsedAt
        }
    }
}

extension GitHub.OrganizationProgrammaticAccessGrantRequest.RepositorySelection {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "none": .none
            case "all": .all
            case "subset": .subset
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .none: "none"
        case .all: "all"
        case .subset: "subset"
        case .other(let value): value
        }
    }
}

extension GitHub.OrganizationProgrammaticAccessGrantRequest {
    public enum RepositorySelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case all
        case subset
        case other(Swift.String)
    }
}

extension GitHub.OrganizationProgrammaticAccessGrantRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var organization: [Swift.String: Swift.String]?
        public var repository: [Swift.String: Swift.String]?
        public var other: [Swift.String: Swift.String]?

        public init(organization: [Swift.String: Swift.String]? = nil, repository: [Swift.String: Swift.String]? = nil, other: [Swift.String: Swift.String]? = nil) {
            self.organization = organization
            self.repository = repository
            self.other = other
        }
    }
}
