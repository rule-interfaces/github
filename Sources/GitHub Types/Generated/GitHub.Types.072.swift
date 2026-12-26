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
    public struct CodeScanningAlertLinkedIssue: Hashable, Sendable, JSON.Coded {
        public var number: Int64
        public var title: Swift.String
        public var state: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var repository: GitHub.SimpleRepository
        public var issueType: GitHub.IssueType?

        public init(
            number: Int64,
            title: Swift.String,
            state: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            repository: GitHub.SimpleRepository,
            issueType: GitHub.IssueType? = nil
        ) {
            self.number = number
            self.title = title
            self.state = state
            self.url = url
            self.htmlUrl = htmlUrl
            self.repository = repository
            self.issueType = issueType
        }
    }
}
