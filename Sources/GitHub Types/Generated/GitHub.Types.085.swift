public import Coder
public import GitHub
public import GitHub_Types_2
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MovedColumnInProjectIssueEvent: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Swift.String
        public var actor: GitHub.SimpleUser
        public var event: Swift.String
        public var createdAt: Swift.String
        public var commitId: Swift.String?
        public var commitUrl: Swift.String?
        public var performedViaGithubApp: GitHub.NullableIntegration?
        public var projectCard: GitHub.MovedColumnInProjectIssueEvent.ProjectCard?

        public init(
            id: Int64,
            nodeId: Swift.String,
            url: Swift.String,
            actor: GitHub.SimpleUser,
            event: Swift.String,
            createdAt: Swift.String,
            commitId: Swift.String? = nil,
            commitUrl: Swift.String? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil,
            projectCard: GitHub.MovedColumnInProjectIssueEvent.ProjectCard? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.actor = actor
            self.event = event
            self.createdAt = createdAt
            self.commitId = commitId
            self.commitUrl = commitUrl
            self.performedViaGithubApp = performedViaGithubApp
            self.projectCard = projectCard
        }
    }
}

extension GitHub.MovedColumnInProjectIssueEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectCard: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var projectId: Int64
        public var projectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var columnName: Swift.String
        public var previousColumnName: Swift.String?

        public init(
            id: Int64,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            projectId: Int64,
            projectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            columnName: Swift.String,
            previousColumnName: Swift.String? = nil
        ) {
            self.id = id
            self.url = url
            self.projectId = projectId
            self.projectUrl = projectUrl
            self.columnName = columnName
            self.previousColumnName = previousColumnName
        }
    }
}
