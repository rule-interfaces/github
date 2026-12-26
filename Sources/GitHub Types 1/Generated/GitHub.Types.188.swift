public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsRuleRestrictActionEvents: Hashable, Sendable, JSON.Coded {
        public let type: GitHub.ActionsRuleRestrictActionEvents.TypeValue
        public var parameters: GitHub.ActionsRuleRestrictActionEvents.Parameters?

        public init(parameters: GitHub.ActionsRuleRestrictActionEvents.Parameters? = nil) {
            self.parameters = parameters
            self.type = .restrictActionEvents
        }

        private init(type: GitHub.ActionsRuleRestrictActionEvents.TypeValue, parameters: GitHub.ActionsRuleRestrictActionEvents.Parameters?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension GitHub.ActionsRuleRestrictActionEvents.TypeValue {
    public var description: Swift.String { rawValue }
}

extension GitHub.ActionsRuleRestrictActionEvents.Parameters.AllowedEvents {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "branch_protection_rule": .branchProtectionRule
            case "check_run": .checkRun
            case "check_suite": .checkSuite
            case "create": .create
            case "delete": .delete
            case "deployment": .deployment
            case "deployment_status": .deploymentStatus
            case "discussion": .discussion
            case "discussion_comment": .discussionComment
            case "fork": .fork
            case "gollum": .gollum
            case "image_version": .imageVersion
            case "issue_comment": .issueComment
            case "issues": .issues
            case "label": .label
            case "merge_group": .mergeGroup
            case "milestone": .milestone
            case "page_build": .pageBuild
            case "project": .project
            case "project_card": .projectCard
            case "project_column": .projectColumn
            case "public": .`public`
            case "pull_request": .pullRequest
            case "pull_request_review": .pullRequestReview
            case "pull_request_review_comment": .pullRequestReviewComment
            case "pull_request_target": .pullRequestTarget
            case "push": .push
            case "registry_package": .registryPackage
            case "release": .release
            case "repository_dispatch": .repositoryDispatch
            case "schedule": .schedule
            case "status": .status
            case "watch": .watch
            case "workflow_call": .workflowCall
            case "workflow_dispatch": .workflowDispatch
            case "workflow_run": .workflowRun
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .branchProtectionRule: "branch_protection_rule"
        case .checkRun: "check_run"
        case .checkSuite: "check_suite"
        case .create: "create"
        case .delete: "delete"
        case .deployment: "deployment"
        case .deploymentStatus: "deployment_status"
        case .discussion: "discussion"
        case .discussionComment: "discussion_comment"
        case .fork: "fork"
        case .gollum: "gollum"
        case .imageVersion: "image_version"
        case .issueComment: "issue_comment"
        case .issues: "issues"
        case .label: "label"
        case .mergeGroup: "merge_group"
        case .milestone: "milestone"
        case .pageBuild: "page_build"
        case .project: "project"
        case .projectCard: "project_card"
        case .projectColumn: "project_column"
        case .`public`: "public"
        case .pullRequest: "pull_request"
        case .pullRequestReview: "pull_request_review"
        case .pullRequestReviewComment: "pull_request_review_comment"
        case .pullRequestTarget: "pull_request_target"
        case .push: "push"
        case .registryPackage: "registry_package"
        case .release: "release"
        case .repositoryDispatch: "repository_dispatch"
        case .schedule: "schedule"
        case .status: "status"
        case .watch: "watch"
        case .workflowCall: "workflow_call"
        case .workflowDispatch: "workflow_dispatch"
        case .workflowRun: "workflow_run"
        case .other(let value): value
        }
    }
}

extension GitHub.ActionsRuleRestrictActionEvents.Parameters {
    public enum AllowedEvents: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case branchProtectionRule
        case checkRun
        case checkSuite
        case create
        case delete
        case deployment
        case deploymentStatus
        case discussion
        case discussionComment
        case fork
        case gollum
        case imageVersion
        case issueComment
        case issues
        case label
        case mergeGroup
        case milestone
        case pageBuild
        case project
        case projectCard
        case projectColumn
        case `public`
        case pullRequest
        case pullRequestReview
        case pullRequestReviewComment
        case pullRequestTarget
        case push
        case registryPackage
        case release
        case repositoryDispatch
        case schedule
        case status
        case watch
        case workflowCall
        case workflowDispatch
        case workflowRun
        case other(Swift.String)
    }
}

extension GitHub.ActionsRuleRestrictActionEvents {
    public enum TypeValue: Swift.String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restrictActionEvents = "restrict_action_events"
    }
}

extension GitHub.ActionsRuleRestrictActionEvents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var allowedEvents: [GitHub.ActionsRuleRestrictActionEvents.Parameters.AllowedEvents]

        public init(allowedEvents: [GitHub.ActionsRuleRestrictActionEvents.Parameters.AllowedEvents]) {
            self.allowedEvents = allowedEvents
        }
    }
}
