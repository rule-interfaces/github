public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableIssueReference: Hashable, Sendable, JSON.Coded {
        public var number: Int64
        public var title: Swift.String
        public var state: Swift.String
        public var repository: GitHub.SimpleRepository
        public var stateReason: Swift.String?
        public var issueType: GitHub.NullableIssueReference.IssueType?

        public init(
            number: Int64,
            title: Swift.String,
            state: Swift.String,
            repository: GitHub.SimpleRepository,
            stateReason: Swift.String? = nil,
            issueType: GitHub.NullableIssueReference.IssueType? = nil
        ) {
            self.number = number
            self.title = title
            self.state = state
            self.repository = repository
            self.stateReason = stateReason
            self.issueType = issueType
        }
    }
}

extension GitHub.NullableIssueReference {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueType: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var name: Swift.String
        public var color: Swift.String?

        public init(id: Int64, nodeId: Swift.String, name: Swift.String, color: Swift.String? = nil) {
            self.id = id
            self.nodeId = nodeId
            self.name = name
            self.color = color
        }
    }
}
