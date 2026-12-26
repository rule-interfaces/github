public import Coder
public import GitHub
public import GitHub_Types_1
public import GitHub_Types_2
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitComparison: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var permalinkUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var diffUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var patchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var baseCommit: GitHub.Commit
        public var mergeBaseCommit: GitHub.Commit
        public var status: GitHub.CommitComparison.Status
        public var aheadBy: Int64
        public var behindBy: Int64
        public var totalCommits: Int64
        public var commits: [GitHub.Commit]
        public var files: [GitHub.DiffEntry]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            permalinkUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            diffUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            patchUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            baseCommit: GitHub.Commit,
            mergeBaseCommit: GitHub.Commit,
            status: GitHub.CommitComparison.Status,
            aheadBy: Int64,
            behindBy: Int64,
            totalCommits: Int64,
            commits: [GitHub.Commit],
            files: [GitHub.DiffEntry]? = nil
        ) {
            self.url = url
            self.htmlUrl = htmlUrl
            self.permalinkUrl = permalinkUrl
            self.diffUrl = diffUrl
            self.patchUrl = patchUrl
            self.baseCommit = baseCommit
            self.mergeBaseCommit = mergeBaseCommit
            self.status = status
            self.aheadBy = aheadBy
            self.behindBy = behindBy
            self.totalCommits = totalCommits
            self.commits = commits
            self.files = files
        }
    }
}

extension GitHub.CommitComparison.Status {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "diverged": .diverged
            case "ahead": .ahead
            case "behind": .behind
            case "identical": .identical
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .diverged: "diverged"
        case .ahead: "ahead"
        case .behind: "behind"
        case .identical: "identical"
        case .other(let value): value
        }
    }
}

extension GitHub.CommitComparison {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case diverged
        case ahead
        case behind
        case identical
        case other(Swift.String)
    }
}
