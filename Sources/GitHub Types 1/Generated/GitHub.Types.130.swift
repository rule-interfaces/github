public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Import: Hashable, Sendable, JSON.Coded {
        public var vcsUrl: Swift.String
        public var status: GitHub.Import.Status
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var authorsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var vcs: Swift.String?
        public var useLfs: Bool?
        public var svcRoot: Swift.String?
        public var tfvcProject: Swift.String?
        public var statusText: Swift.String?
        public var failedStep: Swift.String?
        public var errorMessage: Swift.String?
        public var importPercent: Int64?
        public var commitCount: Int64?
        public var pushPercent: Int64?
        public var hasLargeFiles: Bool?
        public var largeFilesSize: Int64?
        public var largeFilesCount: Int64?
        public var projectChoices: [GitHub.Import.ProjectChoices]?
        public var message: Swift.String?
        public var authorsCount: Int64?
        public var svnRoot: Swift.String?

        public init(
            vcsUrl: Swift.String,
            status: GitHub.Import.Status,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            authorsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            vcs: Swift.String? = nil,
            useLfs: Bool? = nil,
            svcRoot: Swift.String? = nil,
            tfvcProject: Swift.String? = nil,
            statusText: Swift.String? = nil,
            failedStep: Swift.String? = nil,
            errorMessage: Swift.String? = nil,
            importPercent: Int64? = nil,
            commitCount: Int64? = nil,
            pushPercent: Int64? = nil,
            hasLargeFiles: Bool? = nil,
            largeFilesSize: Int64? = nil,
            largeFilesCount: Int64? = nil,
            projectChoices: [GitHub.Import.ProjectChoices]? = nil,
            message: Swift.String? = nil,
            authorsCount: Int64? = nil,
            svnRoot: Swift.String? = nil
        ) {
            self.vcsUrl = vcsUrl
            self.status = status
            self.url = url
            self.htmlUrl = htmlUrl
            self.authorsUrl = authorsUrl
            self.repositoryUrl = repositoryUrl
            self.vcs = vcs
            self.useLfs = useLfs
            self.svcRoot = svcRoot
            self.tfvcProject = tfvcProject
            self.statusText = statusText
            self.failedStep = failedStep
            self.errorMessage = errorMessage
            self.importPercent = importPercent
            self.commitCount = commitCount
            self.pushPercent = pushPercent
            self.hasLargeFiles = hasLargeFiles
            self.largeFilesSize = largeFilesSize
            self.largeFilesCount = largeFilesCount
            self.projectChoices = projectChoices
            self.message = message
            self.authorsCount = authorsCount
            self.svnRoot = svnRoot
        }
    }
}

extension GitHub.Import.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "auth": .auth
            case "error": .error
            case "none": .none
            case "detecting": .detecting
            case "choose": .choose
            case "auth_failed": .authFailed
            case "importing": .importing
            case "mapping": .mapping
            case "waiting_to_push": .waitingToPush
            case "pushing": .pushing
            case "complete": .complete
            case "setup": .setup
            case "unknown": .unknown
            case "detection_found_multiple": .detectionFoundMultiple
            case "detection_found_nothing": .detectionFoundNothing
            case "detection_needs_auth": .detectionNeedsAuth
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .auth: "auth"
        case .error: "error"
        case .none: "none"
        case .detecting: "detecting"
        case .choose: "choose"
        case .authFailed: "auth_failed"
        case .importing: "importing"
        case .mapping: "mapping"
        case .waitingToPush: "waiting_to_push"
        case .pushing: "pushing"
        case .complete: "complete"
        case .setup: "setup"
        case .unknown: "unknown"
        case .detectionFoundMultiple: "detection_found_multiple"
        case .detectionFoundNothing: "detection_found_nothing"
        case .detectionNeedsAuth: "detection_needs_auth"
        case .other(let value): value
        }
    }
}

extension GitHub.Import {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auth
        case error
        case none
        case detecting
        case choose
        case authFailed
        case importing
        case mapping
        case waitingToPush
        case pushing
        case complete
        case setup
        case unknown
        case detectionFoundMultiple
        case detectionFoundNothing
        case detectionNeedsAuth
        case other(Swift.String)
    }
}

extension GitHub.Import {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectChoices: Hashable, Sendable, JSON.Coded {
        public var vcs: Swift.String?
        public var tfvcProject: Swift.String?
        public var humanName: Swift.String?

        public init(vcs: Swift.String? = nil, tfvcProject: Swift.String? = nil, humanName: Swift.String? = nil) {
            self.vcs = vcs
            self.tfvcProject = tfvcProject
            self.humanName = humanName
        }
    }
}
