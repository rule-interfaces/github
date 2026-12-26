public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NullableOrganizationSimple: Hashable, Sendable, JSON.Coded {
        public var login: Swift.String
        public var id: Int64
        public var nodeId: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var hooksUrl: Swift.String
        public var issuesUrl: Swift.String
        public var membersUrl: Swift.String
        public var publicMembersUrl: Swift.String
        public var avatarUrl: Swift.String
        public var description: Swift.String?

        public init(
            login: Swift.String,
            id: Int64,
            nodeId: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            reposUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            eventsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            hooksUrl: Swift.String,
            issuesUrl: Swift.String,
            membersUrl: Swift.String,
            publicMembersUrl: Swift.String,
            avatarUrl: Swift.String,
            description: Swift.String? = nil
        ) {
            self.login = login
            self.id = id
            self.nodeId = nodeId
            self.url = url
            self.reposUrl = reposUrl
            self.eventsUrl = eventsUrl
            self.hooksUrl = hooksUrl
            self.issuesUrl = issuesUrl
            self.membersUrl = membersUrl
            self.publicMembersUrl = publicMembersUrl
            self.avatarUrl = avatarUrl
            self.description = description
        }
    }
}
