public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagesDeploymentStatus: Hashable, Sendable, JSON.Coded {
        public var status: GitHub.PagesDeploymentStatus.Status?

        public init(status: GitHub.PagesDeploymentStatus.Status? = nil) {
            self.status = status
        }
    }
}

extension GitHub.PagesDeploymentStatus.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "deployment_in_progress": .deploymentInProgress
            case "syncing_files": .syncingFiles
            case "finished_file_sync": .finishedFileSync
            case "updating_pages": .updatingPages
            case "purging_cdn": .purgingCdn
            case "deployment_cancelled": .deploymentCancelled
            case "deployment_failed": .deploymentFailed
            case "deployment_content_failed": .deploymentContentFailed
            case "deployment_attempt_error": .deploymentAttemptError
            case "deployment_lost": .deploymentLost
            case "succeed": .succeed
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .deploymentInProgress: "deployment_in_progress"
        case .syncingFiles: "syncing_files"
        case .finishedFileSync: "finished_file_sync"
        case .updatingPages: "updating_pages"
        case .purgingCdn: "purging_cdn"
        case .deploymentCancelled: "deployment_cancelled"
        case .deploymentFailed: "deployment_failed"
        case .deploymentContentFailed: "deployment_content_failed"
        case .deploymentAttemptError: "deployment_attempt_error"
        case .deploymentLost: "deployment_lost"
        case .succeed: "succeed"
        case .other(let value): value
        }
    }
}

extension GitHub.PagesDeploymentStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deploymentInProgress
        case syncingFiles
        case finishedFileSync
        case updatingPages
        case purgingCdn
        case deploymentCancelled
        case deploymentFailed
        case deploymentContentFailed
        case deploymentAttemptError
        case deploymentLost
        case succeed
        case other(Swift.String)
    }
}
