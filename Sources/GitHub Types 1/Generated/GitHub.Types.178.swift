public import Coder
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var login: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var displayLogin: Swift.String?
        public var gravatarId: Swift.String?

        public init(
            id: Int64,
            login: Swift.String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            avatarUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            displayLogin: Swift.String? = nil,
            gravatarId: Swift.String? = nil
        ) {
            self.id = id
            self.login = login
            self.url = url
            self.avatarUrl = avatarUrl
            self.displayLogin = displayLogin
            self.gravatarId = gravatarId
        }
    }
}
