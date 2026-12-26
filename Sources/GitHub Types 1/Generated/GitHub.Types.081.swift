public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConcurrencyGroup: Hashable, Sendable, JSON.Coded {
        public var groupName: Swift.String
        public var groupUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var totalCount: Int64
        public var groupMembers: [GitHub.ConcurrencyGroup.GroupMembers]

        public init(groupName: Swift.String, groupUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, totalCount: Int64, groupMembers: [GitHub.ConcurrencyGroup.GroupMembers]) {
            self.groupName = groupName
            self.groupUrl = groupUrl
            self.totalCount = totalCount
            self.groupMembers = groupMembers
        }
    }
}

extension GitHub.ConcurrencyGroup.GroupMembers.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .inProgress: "in_progress"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension GitHub.ConcurrencyGroup.GroupMembers {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case pending
        case other(Swift.String)
    }
}

extension GitHub.ConcurrencyGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupMembers: Hashable, Sendable, JSON.Coded {
        public var runId: Int64
        public var runName: Swift.String
        public var status: GitHub.ConcurrencyGroup.GroupMembers.Status
        public var runUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var runHtmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var jobId: Int64?
        public var jobName: Swift.String?
        public var jobUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var jobHtmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            runId: Int64,
            runName: Swift.String,
            status: GitHub.ConcurrencyGroup.GroupMembers.Status,
            runUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            runHtmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            jobId: Int64? = nil,
            jobName: Swift.String? = nil,
            jobUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            jobHtmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.runId = runId
            self.runName = runName
            self.status = status
            self.runUrl = runUrl
            self.runHtmlUrl = runHtmlUrl
            self.jobId = jobId
            self.jobName = jobName
            self.jobUrl = jobUrl
            self.jobHtmlUrl = jobHtmlUrl
        }
    }
}
