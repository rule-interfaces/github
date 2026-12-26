public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vulnerability: Hashable, Sendable, JSON.Coded {
        public var package: GitHub.Vulnerability.Package?
        public var vulnerableVersionRange: Swift.String?
        public var firstPatchedVersion: Swift.String?
        public var vulnerableFunctions: [Swift.String]?

        public init(package: GitHub.Vulnerability.Package? = nil, vulnerableVersionRange: Swift.String? = nil, firstPatchedVersion: Swift.String? = nil, vulnerableFunctions: [Swift.String]? = nil) {
            self.package = package
            self.vulnerableVersionRange = vulnerableVersionRange
            self.firstPatchedVersion = firstPatchedVersion
            self.vulnerableFunctions = vulnerableFunctions
        }
    }
}

extension GitHub.Vulnerability.Package.Ecosystem {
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

extension GitHub.Vulnerability.Package {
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

extension GitHub.Vulnerability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Package: Hashable, Sendable, JSON.Coded {
        public var ecosystem: GitHub.Vulnerability.Package.Ecosystem
        public var name: Swift.String?

        public init(ecosystem: GitHub.Vulnerability.Package.Ecosystem, name: Swift.String? = nil) {
            self.ecosystem = ecosystem
            self.name = name
        }
    }
}
