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
    public struct Authorization: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var token: Swift.String
        public var app: GitHub.Authorization.App
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var scopes: [Swift.String]?
        public var tokenLastEight: Swift.String?
        public var hashedToken: Swift.String?
        public var note: Swift.String?
        public var noteUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fingerprint: Swift.String?
        public var user: GitHub.NullableSimpleUser?
        public var installation: GitHub.NullableScopedInstallation?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Int64,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            token: Swift.String,
            app: GitHub.Authorization.App,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            scopes: [Swift.String]? = nil,
            tokenLastEight: Swift.String? = nil,
            hashedToken: Swift.String? = nil,
            note: Swift.String? = nil,
            noteUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fingerprint: Swift.String? = nil,
            user: GitHub.NullableSimpleUser? = nil,
            installation: GitHub.NullableScopedInstallation? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.url = url
            self.token = token
            self.app = app
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.scopes = scopes
            self.tokenLastEight = tokenLastEight
            self.hashedToken = hashedToken
            self.note = note
            self.noteUrl = noteUrl
            self.fingerprint = fingerprint
            self.user = user
            self.installation = installation
            self.expiresAt = expiresAt
        }
    }
}

extension GitHub.Authorization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var clientId: Swift.String
        public var name: Swift.String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(clientId: Swift.String, name: Swift.String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.clientId = clientId
            self.name = name
            self.url = url
        }
    }
}
