public import Coder
public import Email
import Email_JSON
public import GitHub
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var primary: Bool
        public var verified: Bool
        public var visibility: Swift.String?

        public init(email: Coder::Coder.Text<Email::Email.Address>, primary: Bool, verified: Bool, visibility: Swift.String? = nil) {
            self.email = email
            self.primary = primary
            self.verified = verified
            self.visibility = visibility
        }
    }
}
