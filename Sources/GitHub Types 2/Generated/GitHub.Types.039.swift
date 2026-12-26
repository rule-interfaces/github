public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationProgrammaticAccessGrant: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var owner: GitHub.SimpleUser
        public var repositorySelection: GitHub.OrganizationProgrammaticAccessGrant.RepositorySelection
        public var repositoriesUrl: Swift.String
        public var permissions: GitHub.OrganizationProgrammaticAccessGrant.Permissions
        public var accessGrantedAt: Swift.String
        public var tokenId: Int64
        public var tokenName: Swift.String
        public var tokenExpired: Bool
        public var tokenExpiresAt: Swift.String?
        public var tokenLastUsedAt: Swift.String?

        public init(
            id: Int64,
            owner: GitHub.SimpleUser,
            repositorySelection: GitHub.OrganizationProgrammaticAccessGrant.RepositorySelection,
            repositoriesUrl: Swift.String,
            permissions: GitHub.OrganizationProgrammaticAccessGrant.Permissions,
            accessGrantedAt: Swift.String,
            tokenId: Int64,
            tokenName: Swift.String,
            tokenExpired: Bool,
            tokenExpiresAt: Swift.String? = nil,
            tokenLastUsedAt: Swift.String? = nil
        ) {
            self.id = id
            self.owner = owner
            self.repositorySelection = repositorySelection
            self.repositoriesUrl = repositoriesUrl
            self.permissions = permissions
            self.accessGrantedAt = accessGrantedAt
            self.tokenId = tokenId
            self.tokenName = tokenName
            self.tokenExpired = tokenExpired
            self.tokenExpiresAt = tokenExpiresAt
            self.tokenLastUsedAt = tokenLastUsedAt
        }
    }
}

extension GitHub.OrganizationProgrammaticAccessGrant.RepositorySelection {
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

extension GitHub.OrganizationProgrammaticAccessGrant {
    public enum RepositorySelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case all
        case subset
        case other(Swift.String)
    }
}

extension GitHub.OrganizationProgrammaticAccessGrant {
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
