public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableScopedInstallation: Hashable, Sendable, JSON.Coded {
        public var permissions: GitHub.AppPermissions
        public var repositorySelection: GitHub.NullableScopedInstallation.RepositorySelection
        public var repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var account: GitHub.SimpleUser
        public var singleFileName: Swift.String?
        public var hasMultipleSingleFiles: Bool?
        public var singleFilePaths: [Swift.String]?

        public init(
            permissions: GitHub.AppPermissions,
            repositorySelection: GitHub.NullableScopedInstallation.RepositorySelection,
            repositoriesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            account: GitHub.SimpleUser,
            singleFileName: Swift.String? = nil,
            hasMultipleSingleFiles: Bool? = nil,
            singleFilePaths: [Swift.String]? = nil
        ) {
            self.permissions = permissions
            self.repositorySelection = repositorySelection
            self.repositoriesUrl = repositoriesUrl
            self.account = account
            self.singleFileName = singleFileName
            self.hasMultipleSingleFiles = hasMultipleSingleFiles
            self.singleFilePaths = singleFilePaths
        }
    }
}

extension GitHub.NullableScopedInstallation.RepositorySelection {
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

extension GitHub.NullableScopedInstallation {
    public enum RepositorySelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case selected
        case other(Swift.String)
    }
}
