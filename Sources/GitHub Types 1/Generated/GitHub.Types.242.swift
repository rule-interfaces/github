public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueEventRename: Hashable, Sendable, JSON.Coded {
        public var from: Swift.String
        public var to: Swift.String

        public init(from: Swift.String, to: Swift.String) {
            self.from = from
            self.to = to
        }
    }
}
