public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationToken: Hashable, Sendable, JSON.Coded {
        public var token: Swift.String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var permissions: JSON?
        public var repositories: [GitHub.Repository]?
        public var singleFile: Swift.String?
        public var repositorySelection: GitHub.AuthenticationToken.RepositorySelection?

        public init(
            token: Swift.String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            permissions: JSON? = nil,
            repositories: [GitHub.Repository]? = nil,
            singleFile: Swift.String? = nil,
            repositorySelection: GitHub.AuthenticationToken.RepositorySelection? = nil
        ) {
            self.token = token
            self.expiresAt = expiresAt
            self.permissions = permissions
            self.repositories = repositories
            self.singleFile = singleFile
            self.repositorySelection = repositorySelection
        }
    }
}

extension GitHub.AuthenticationToken.RepositorySelection {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHub.AuthenticationToken {
    public enum RepositorySelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case selected
        case other(Swift.String)
    }
}
