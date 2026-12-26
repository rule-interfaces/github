public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependabotAlertPackage: Hashable, Sendable, JSON.Coded {
        public var ecosystem: Swift.String
        public var name: Swift.String

        public init(ecosystem: Swift.String, name: Swift.String) {
            self.ecosystem = ecosystem
            self.name = name
        }
    }
}
