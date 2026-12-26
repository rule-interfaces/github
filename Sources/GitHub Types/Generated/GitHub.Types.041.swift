public import Coder
public import GitHub
public import GitHub_Types_2
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CombinedCommitStatus: Hashable, Sendable, JSON.Coded {
        public var state: Swift.String
        public var statuses: [GitHub.SimpleCommitStatus]
        public var sha: Swift.String
        public var totalCount: Int64
        public var repository: GitHub.MinimalRepository
        public var commitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(
            state: Swift.String,
            statuses: [GitHub.SimpleCommitStatus],
            sha: Swift.String,
            totalCount: Int64,
            repository: GitHub.MinimalRepository,
            commitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        ) {
            self.state = state
            self.statuses = statuses
            self.sha = sha
            self.totalCount = totalCount
            self.repository = repository
            self.commitUrl = commitUrl
            self.url = url
        }
    }
}
