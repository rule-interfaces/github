public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanningStatus: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: Swift.String
        public var category: Swift.String

        public init(id: Int64, name: Swift.String, category: Swift.String) {
            self.id = id
            self.name = name
            self.category = category
        }
    }
}
