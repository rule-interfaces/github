public import Coder
public import GitHub
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestArtifactVersion: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var name: Swift.String
        public var body: Swift.String
        public var commitOid: Swift.String?
        public var actor: GitHub.PullRequestArtifactVersion.Actor?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            version: Int64,
            name: Swift.String,
            body: Swift.String,
            commitOid: Swift.String? = nil,
            actor: GitHub.PullRequestArtifactVersion.Actor? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.version = version
            self.name = name
            self.body = body
            self.commitOid = commitOid
            self.actor = actor
            self.createdAt = createdAt
        }
    }
}

extension GitHub.PullRequestArtifactVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var id: Int64

        public init(login: Swift.String, id: Int64) {
            self.login = login
            self.id = id
        }
    }
}
