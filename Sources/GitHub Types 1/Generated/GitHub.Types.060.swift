public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageVersion: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var url: Swift.String
        public var packageHtmlUrl: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var htmlUrl: Swift.String?
        public var license: Swift.String?
        public var description: Swift.String?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: GitHub.PackageVersion.Metadata?

        public init(
            id: Int64,
            name: Swift.String,
            url: Swift.String,
            packageHtmlUrl: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            htmlUrl: Swift.String? = nil,
            license: Swift.String? = nil,
            description: Swift.String? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: GitHub.PackageVersion.Metadata? = nil
        ) {
            self.id = id
            self.name = name
            self.url = url
            self.packageHtmlUrl = packageHtmlUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.htmlUrl = htmlUrl
            self.license = license
            self.description = description
            self.deletedAt = deletedAt
            self.metadata = metadata
        }
    }
}

extension GitHub.PackageVersion.Metadata.PackageType {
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

extension GitHub.PackageVersion.Metadata {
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

extension GitHub.PackageVersion.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Container: Hashable, Sendable, JSON.Coded {
        public var tags: [Swift.String]

        public init(tags: [Swift.String]) {
            self.tags = tags
        }
    }
}

extension GitHub.PackageVersion.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Docker: Hashable, Sendable, JSON.Coded {
        public var tag: [Swift.String]?

        public init(tag: [Swift.String]? = nil) {
            self.tag = tag
        }
    }
}

extension GitHub.PackageVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var packageType: GitHub.PackageVersion.Metadata.PackageType
        public var container: GitHub.PackageVersion.Metadata.Container?
        public var docker: GitHub.PackageVersion.Metadata.Docker?

        public init(packageType: GitHub.PackageVersion.Metadata.PackageType, container: GitHub.PackageVersion.Metadata.Container? = nil, docker: GitHub.PackageVersion.Metadata.Docker? = nil) {
            self.packageType = packageType
            self.container = container
            self.docker = docker
        }
    }
}
