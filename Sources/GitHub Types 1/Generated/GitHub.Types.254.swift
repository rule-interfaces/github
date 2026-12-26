public import Coder
public import Email
import Email_JSON
public import GitHub
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceAccount: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var type: Swift.String
        public var login: Swift.String
        public var nodeId: Swift.String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var organizationBillingEmail: Coder::Coder.Text<Email::Email.Address>?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            type: Swift.String,
            login: Swift.String,
            nodeId: Swift.String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            organizationBillingEmail: Coder::Coder.Text<Email::Email.Address>? = nil
        ) {
            self.url = url
            self.id = id
            self.type = type
            self.login = login
            self.nodeId = nodeId
            self.email = email
            self.organizationBillingEmail = organizationBillingEmail
        }
    }
}
