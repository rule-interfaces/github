public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepositoryRuleDeletion: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.RepositoryRuleDeletion.TypeValue

        public init() {
            self.type = .deletion
        }

        private init(type: GitHub.RepositoryRuleDeletion.TypeValue) {
            self.type = type
        }
    }
}

extension GitHub.RepositoryRuleDeletion.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.RepositoryRuleDeletion {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deletion
    }
}
