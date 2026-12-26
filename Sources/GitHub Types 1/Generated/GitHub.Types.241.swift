public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueEventProjectCard: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var projectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var projectId: Int64
        public var columnName: Swift.String
        public var previousColumnName: Swift.String?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            projectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            projectId: Int64,
            columnName: Swift.String,
            previousColumnName: Swift.String? = nil
        ) {
            self.url = url
            self.id = id
            self.projectUrl = projectUrl
            self.projectId = projectId
            self.columnName = columnName
            self.previousColumnName = previousColumnName
        }
    }
}
