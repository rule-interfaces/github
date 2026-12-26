public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubIssuesSummary: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var completed: Int64
        public var percentCompleted: Int64

        public init(total: Int64, completed: Int64, percentCompleted: Int64) {
            self.total = total
            self.completed = completed
            self.percentCompleted = percentCompleted
        }
    }
}
