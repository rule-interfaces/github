public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenamedIssueEvent: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Swift.String
        public var actor: GitHub.SimpleUser
        public var event: Swift.String
        public var createdAt: Swift.String
        public var rename: GitHub.RenamedIssueEvent.Rename
        public var commitId: Swift.String?
        public var commitUrl: Swift.String?
        public var performedViaGithubApp: GitHub.NullableIntegration?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Swift.String,
            actor: GitHub.SimpleUser,
            event: Swift.String,
            createdAt: Swift.String,
            rename: GitHub.RenamedIssueEvent.Rename,
            commitId: Swift.String? = nil,
            commitUrl: Swift.String? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.actor = actor
            self.event = event
            self.createdAt = createdAt
            self.rename = rename
            self.commitId = commitId
            self.commitUrl = commitUrl
            self.performedViaGithubApp = performedViaGithubApp
        }
    }
}

extension GitHub.RenamedIssueEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rename: Hashable, Sendable, JSON.Coded {
        public var from: Swift.String
        public var to: Swift.String

        public init(from: Swift.String, to: Swift.String) {
            self.from = from
            self.to = to
        }
    }
}
