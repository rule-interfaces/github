public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsV2Field: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var projectUrl: Swift.String
        public var name: Swift.String
        public var dataType: GitHub.ProjectsV2Field.DataType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var issueFieldId: Int64?
        public var nodeId: Swift.String?
        public var options: [GitHub.ProjectsV2SingleSelectOptions]?
        public var configuration: GitHub.ProjectsV2Field.Configuration?

        public init(
            id: Int64,
            projectUrl: Swift.String,
            name: Swift.String,
            dataType: GitHub.ProjectsV2Field.DataType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            issueFieldId: Int64? = nil,
            nodeId: Swift.String? = nil,
            options: [GitHub.ProjectsV2SingleSelectOptions]? = nil,
            configuration: GitHub.ProjectsV2Field.Configuration? = nil
        ) {
            self.id = id
            self.projectUrl = projectUrl
            self.name = name
            self.dataType = dataType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.issueFieldId = issueFieldId
            self.nodeId = nodeId
            self.options = options
            self.configuration = configuration
        }
    }
}

extension GitHub.ProjectsV2Field.DataType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "assignees": .assignees
            case "linked_pull_requests": .linkedPullRequests
            case "reviewers": .reviewers
            case "labels": .labels
            case "milestone": .milestone
            case "repository": .repository
            case "title": .title
            case "text": .text
            case "single_select": .singleSelect
            case "number": .number
            case "date": .date
            case "iteration": .iteration
            case "issue_type": .issueType
            case "parent_issue": .parentIssue
            case "sub_issues_progress": .subIssuesProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .assignees: "assignees"
        case .linkedPullRequests: "linked_pull_requests"
        case .reviewers: "reviewers"
        case .labels: "labels"
        case .milestone: "milestone"
        case .repository: "repository"
        case .title: "title"
        case .text: "text"
        case .singleSelect: "single_select"
        case .number: "number"
        case .date: "date"
        case .iteration: "iteration"
        case .issueType: "issue_type"
        case .parentIssue: "parent_issue"
        case .subIssuesProgress: "sub_issues_progress"
        case .other(let value): value
        }
    }
}

extension GitHub.ProjectsV2Field {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assignees
        case linkedPullRequests
        case reviewers
        case labels
        case milestone
        case repository
        case title
        case text
        case singleSelect
        case number
        case date
        case iteration
        case issueType
        case parentIssue
        case subIssuesProgress
        case other(Swift.String)
    }
}

extension GitHub.ProjectsV2Field {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var startDay: Int64?
        public var duration: Int64?
        public var iterations: [GitHub.ProjectsV2IterationSettings]?

        public init(startDay: Int64? = nil, duration: Int64? = nil, iterations: [GitHub.ProjectsV2IterationSettings]? = nil) {
            self.startDay = startDay
            self.duration = duration
            self.iterations = iterations
        }
    }
}
