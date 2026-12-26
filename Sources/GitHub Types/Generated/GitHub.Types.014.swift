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
    public struct Package: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var packageType: GitHub.Package.PackageType
        public var url: Swift.String
        public var htmlUrl: Swift.String
        public var versionCount: Int64
        public var visibility: GitHub.Package.Visibility
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var owner: GitHub.NullableSimpleUser?
        public var repository: GitHub.NullableMinimalRepository?

        public init(
            id: Int64,
            name: Swift.String,
            packageType: GitHub.Package.PackageType,
            url: Swift.String,
            htmlUrl: Swift.String,
            versionCount: Int64,
            visibility: GitHub.Package.Visibility,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            owner: GitHub.NullableSimpleUser? = nil,
            repository: GitHub.NullableMinimalRepository? = nil
        ) {
            self.id = id
            self.name = name
            self.packageType = packageType
            self.url = url
            self.htmlUrl = htmlUrl
            self.versionCount = versionCount
            self.visibility = visibility
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.owner = owner
            self.repository = repository
        }
    }
}

extension GitHub.Package.PackageType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "npm": .npm
            case "maven": .maven
            case "rubygems": .rubygems
            case "docker": .docker
            case "nuget": .nuget
            case "container": .container
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .npm: "npm"
        case .maven: "maven"
        case .rubygems: "rubygems"
        case .docker: "docker"
        case .nuget: "nuget"
        case .container: "container"
        case .other(let value): value
        }
    }
}

extension GitHub.Package.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "private": .`private`
            case "public": .`public`
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`private`: "private"
        case .`public`: "public"
        case .other(let value): value
        }
    }
}

extension GitHub.Package {
    public enum PackageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case npm
        case maven
        case rubygems
        case docker
        case nuget
        case container
        case other(Swift.String)
    }
}

extension GitHub.Package {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `private`
        case `public`
        case other(Swift.String)
    }
}
