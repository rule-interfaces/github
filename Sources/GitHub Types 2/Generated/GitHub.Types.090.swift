public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageBuild: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var status: Swift.String
        public var error: GitHub.PageBuild.Error
        public var commit: Swift.String
        public var duration: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var pusher: GitHub.NullableSimpleUser?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            status: Swift.String,
            error: GitHub.PageBuild.Error,
            commit: Swift.String,
            duration: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            pusher: GitHub.NullableSimpleUser? = nil
        ) {
            self.url = url
            self.status = status
            self.error = error
            self.commit = commit
            self.duration = duration
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.pusher = pusher
        }
    }
}

extension GitHub.PageBuild {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var message: Swift.String?

        public init(message: Swift.String? = nil) {
            self.message = message
        }
    }
}
