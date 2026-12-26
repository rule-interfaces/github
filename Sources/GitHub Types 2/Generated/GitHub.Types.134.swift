public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsV2DraftIssue: Hashable, Sendable, JSON.Coded {
        public var id: Double
        public var nodeId: Swift.String
        public var title: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var body: Swift.String?
        public var user: GitHub.NullableSimpleUser?

        public init(
            id: Double,
            nodeId: Swift.String,
            title: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            body: Swift.String? = nil,
            user: GitHub.NullableSimpleUser? = nil
        ) {
            self.id = id
            self.nodeId = nodeId
            self.title = title
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.body = body
            self.user = user
        }
    }
}
