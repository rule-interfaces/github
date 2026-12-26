public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBudget: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String
        public var id: Swift.String

        public init(message: Swift.String, id: Swift.String) {
            self.message = message
            self.id = id
        }
    }
}
