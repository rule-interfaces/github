public import Coder
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueArtifact: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var number: Int64
        public var type: Swift.String
        public var name: Swift.String
        public var body: Swift.String
        public var description: Swift.String
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var bodyHtml: Swift.String?
        public var creator: GitHub.IssueArtifact.Creator?
        public var updatedByActor: GitHub.IssueArtifact.UpdatedByActor?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64,
            number: Int64,
            type: Swift.String,
            name: Swift.String,
            body: Swift.String,
            description: Swift.String,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            bodyHtml: Swift.String? = nil,
            creator: GitHub.IssueArtifact.Creator? = nil,
            updatedByActor: GitHub.IssueArtifact.UpdatedByActor? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.number = number
            self.type = type
            self.name = name
            self.body = body
            self.description = description
            self.htmlUrl = htmlUrl
            self.bodyHtml = bodyHtml
            self.creator = creator
            self.updatedByActor = updatedByActor
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension GitHub.IssueArtifact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var id: Int64

        public init(login: Swift.String, id: Int64) {
            self.login = login
            self.id = id
        }
    }
}

extension GitHub.IssueArtifact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedByActor: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var id: Int64

        public init(login: Swift.String, id: Int64) {
            self.login = login
            self.id = id
        }
    }
}
