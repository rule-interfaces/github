public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsRuleRequireLockfile: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.ActionsRuleRequireLockfile.TypeValue

        public init() {
            self.type = .requireLockfile
        }

        private init(type: GitHub.ActionsRuleRequireLockfile.TypeValue) {
            self.type = type
        }
    }
}

extension GitHub.ActionsRuleRequireLockfile.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.ActionsRuleRequireLockfile {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requireLockfile = "require_lockfile"
    }
}
