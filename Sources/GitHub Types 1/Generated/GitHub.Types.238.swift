public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueEventLabel: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String?
        public var color: Swift.String?

        public init(name: Swift.String? = nil, color: Swift.String? = nil) {
            self.name = name
            self.color = color
        }
    }
}
