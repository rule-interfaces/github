public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstallationToken: Hashable, Sendable, JSON.Coded {
        public var token: Swift.String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var permissions: GitHub.AppPermissions?
        public var repositorySelection: GitHub.InstallationToken.RepositorySelection?
        public var repositories: [GitHub.Repository]?
        public var singleFile: Swift.String?
        public var hasMultipleSingleFiles: Bool?
        public var singleFilePaths: [Swift.String]?

        public init(
            token: Swift.String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            permissions: GitHub.AppPermissions? = nil,
            repositorySelection: GitHub.InstallationToken.RepositorySelection? = nil,
            repositories: [GitHub.Repository]? = nil,
            singleFile: Swift.String? = nil,
            hasMultipleSingleFiles: Bool? = nil,
            singleFilePaths: [Swift.String]? = nil
        ) {
            self.token = token
            self.expiresAt = expiresAt
            self.permissions = permissions
            self.repositorySelection = repositorySelection
            self.repositories = repositories
            self.singleFile = singleFile
            self.hasMultipleSingleFiles = hasMultipleSingleFiles
            self.singleFilePaths = singleFilePaths
        }
    }
}

extension GitHub.InstallationToken.RepositorySelection {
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

extension GitHub.InstallationToken {
    public enum RepositorySelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case selected
        case other(Swift.String)
    }
}

extension GitHub.InstallationToken: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": "hidden",
                "expiresAt": expiresAt as Any,
                "permissions": permissions as Any,
                "repositorySelection": repositorySelection as Any,
                "repositories": repositories as Any,
                "singleFile": singleFile as Any,
                "hasMultipleSingleFiles": hasMultipleSingleFiles as Any,
                "singleFilePaths": singleFilePaths as Any,
            ],
            displayStyle: .struct
        )
    }
}
