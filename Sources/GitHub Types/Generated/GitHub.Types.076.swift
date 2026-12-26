public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnlabeledIssueEvent: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Swift.String
        public var actor: GitHub.SimpleUser
        public var event: Swift.String
        public var createdAt: Swift.String
        public var label: GitHub.UnlabeledIssueEvent.Label
        public var commitId: Swift.String?
        public var commitUrl: Swift.String?
        public var performedViaGithubApp: GitHub.NullableIntegration?
        public var intent: GitHub.NullableIssueEventIntent?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Swift.String,
            actor: GitHub.SimpleUser,
            event: Swift.String,
            createdAt: Swift.String,
            label: GitHub.UnlabeledIssueEvent.Label,
            commitId: Swift.String? = nil,
            commitUrl: Swift.String? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil,
            intent: GitHub.NullableIssueEventIntent? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.actor = actor
            self.event = event
            self.createdAt = createdAt
            self.label = label
            self.commitId = commitId
            self.commitUrl = commitUrl
            self.performedViaGithubApp = performedViaGithubApp
            self.intent = intent
        }
    }
}

extension GitHub.UnlabeledIssueEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var color: Swift.String

        public init(name: Swift.String, color: Swift.String) {
            self.name = name
            self.color = color
        }
    }
}
