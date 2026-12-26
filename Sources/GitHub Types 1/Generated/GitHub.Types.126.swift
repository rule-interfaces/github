public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryHashAlgorithm: Hashable, Sendable, JSON.Coded {
        public var hashAlgorithm: GitHub.RepositoryHashAlgorithm.HashAlgorithm

        public init(hashAlgorithm: GitHub.RepositoryHashAlgorithm.HashAlgorithm) {
            self.hashAlgorithm = hashAlgorithm
        }
    }
}

extension GitHub.RepositoryHashAlgorithm.HashAlgorithm {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "sha1": .sha1
            case "sha256": .sha256
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .sha1: "sha1"
        case .sha256: "sha256"
        case .other(let value): value
        }
    }
}

extension GitHub.RepositoryHashAlgorithm {
    public enum HashAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sha1
        case sha256
        case other(Swift.String)
    }
}
