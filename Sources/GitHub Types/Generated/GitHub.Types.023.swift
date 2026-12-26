public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRun: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var nodeId: Swift.String
        public var headSha: Swift.String
        public var path: Swift.String
        public var runNumber: Int64
        public var event: Swift.String
        public var workflowId: Int64
        public var url: Swift.String
        public var htmlUrl: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var jobsUrl: Swift.String
        public var logsUrl: Swift.String
        public var checkSuiteUrl: Swift.String
        public var artifactsUrl: Swift.String
        public var cancelUrl: Swift.String
        public var rerunUrl: Swift.String
        public var workflowUrl: Swift.String
        public var repository: GitHub.MinimalRepository
        public var headRepository: GitHub.MinimalRepository
        public var displayTitle: Swift.String
        public var name: Swift.String?
        public var checkSuiteId: Int64?
        public var checkSuiteNodeId: Swift.String?
        public var headBranch: Swift.String?
        public var runAttempt: Int64?
        public var referencedWorkflows: [GitHub.ReferencedWorkflow]?
        public var status: Swift.String?
        public var conclusion: Swift.String?
        public var pullRequests: [GitHub.PullRequestMinimal]?
        public var actor: GitHub.SimpleUser?
        public var triggeringActor: GitHub.SimpleUser?
        public var runStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var previousAttemptUrl: Swift.String?
        public var headCommit: GitHub.NullableSimpleCommit?
        public var headRepositoryId: Int64?

        public init(
            id: Int64,
            nodeId: Swift.String,
            headSha: Swift.String,
            path: Swift.String,
            runNumber: Int64,
            event: Swift.String,
            workflowId: Int64,
            url: Swift.String,
            htmlUrl: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            jobsUrl: Swift.String,
            logsUrl: Swift.String,
            checkSuiteUrl: Swift.String,
            artifactsUrl: Swift.String,
            cancelUrl: Swift.String,
            rerunUrl: Swift.String,
            workflowUrl: Swift.String,
            repository: GitHub.MinimalRepository,
            headRepository: GitHub.MinimalRepository,
            displayTitle: Swift.String,
            name: Swift.String? = nil,
            checkSuiteId: Int64? = nil,
            checkSuiteNodeId: Swift.String? = nil,
            headBranch: Swift.String? = nil,
            runAttempt: Int64? = nil,
            referencedWorkflows: [GitHub.ReferencedWorkflow]? = nil,
            status: Swift.String? = nil,
            conclusion: Swift.String? = nil,
            pullRequests: [GitHub.PullRequestMinimal]? = nil,
            actor: GitHub.SimpleUser? = nil,
            triggeringActor: GitHub.SimpleUser? = nil,
            runStartedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            previousAttemptUrl: Swift.String? = nil,
            headCommit: GitHub.NullableSimpleCommit? = nil,
            headRepositoryId: Int64? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.headSha = headSha
            self.path = path
            self.runNumber = runNumber
            self.event = event
            self.workflowId = workflowId
            self.url = url
            self.htmlUrl = htmlUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.jobsUrl = jobsUrl
            self.logsUrl = logsUrl
            self.checkSuiteUrl = checkSuiteUrl
            self.artifactsUrl = artifactsUrl
            self.cancelUrl = cancelUrl
            self.rerunUrl = rerunUrl
            self.workflowUrl = workflowUrl
            self.repository = repository
            self.headRepository = headRepository
            self.displayTitle = displayTitle
            self.name = name
            self.checkSuiteId = checkSuiteId
            self.checkSuiteNodeId = checkSuiteNodeId
            self.headBranch = headBranch
            self.runAttempt = runAttempt
            self.referencedWorkflows = referencedWorkflows
            self.status = status
            self.conclusion = conclusion
            self.pullRequests = pullRequests
            self.actor = actor
            self.triggeringActor = triggeringActor
            self.runStartedAt = runStartedAt
            self.previousAttemptUrl = previousAttemptUrl
            self.headCommit = headCommit
            self.headRepositoryId = headRepositoryId
        }
    }
}
