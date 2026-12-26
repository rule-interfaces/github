public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueEventMilestone: Hashable, Sendable, JSON.Coded {
        public var title: Swift.String

        public init(title: Swift.String) {
            self.title = title
        }
    }
}
