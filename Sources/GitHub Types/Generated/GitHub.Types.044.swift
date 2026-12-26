public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentStatus: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var nodeId: Swift.String
        public var state: GitHub.DeploymentStatus.State
        public var description: Swift.String
        public var targetUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deploymentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var creator: GitHub.NullableSimpleUser?
        public var environment: Swift.String?
        public var environmentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var logUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var performedViaGithubApp: GitHub.NullableIntegration?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            nodeId: Swift.String,
            state: GitHub.DeploymentStatus.State,
            description: Swift.String,
            targetUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deploymentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            creator: GitHub.NullableSimpleUser? = nil,
            environment: Swift.String? = nil,
            environmentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            logUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil
        ) {
            self.url = url
            self.id = id
            self.nodeId = nodeId
            self.state = state
            self.description = description
            self.targetUrl = targetUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.deploymentUrl = deploymentUrl
            self.repositoryUrl = repositoryUrl
            self.creator = creator
            self.environment = environment
            self.environmentUrl = environmentUrl
            self.logUrl = logUrl
            self.performedViaGithubApp = performedViaGithubApp
        }
    }
}

extension GitHub.DeploymentStatus.State {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "error": .error
            case "failure": .failure
            case "inactive": .inactive
            case "pending": .pending
            case "success": .success
            case "queued": .queued
            case "in_progress": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .error: "error"
        case .failure: "failure"
        case .inactive: "inactive"
        case .pending: "pending"
        case .success: "success"
        case .queued: "queued"
        case .inProgress: "in_progress"
        case .other(let value): value
        }
    }
}

extension GitHub.DeploymentStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case failure
        case inactive
        case pending
        case success
        case queued
        case inProgress
        case other(Swift.String)
    }
}
