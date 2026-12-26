public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalProperty: Hashable, Sendable, JSON.Coded {
        public var propertyName: Swift.String

        public init(propertyName: Swift.String) {
            self.propertyName = propertyName
        }
    }
}
