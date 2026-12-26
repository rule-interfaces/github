public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts9.Organizations.Settings.Billing.PremiumRequest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(
                org: Swift.String,
                _ query: GitHubContracts9.Organizations.Settings.Billing.PremiumRequest.Usage.Request.GetQuery
            ) async throws(GitHub.Failure) -> GitHub.BillingPremiumRequestUsageReportOrg
        }
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.PremiumRequest.Usage: HTTP.Interface {}

extension GitHubContracts9.Organizations.Settings.Billing.PremiumRequest.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations"
        \.org
        "settings/billing/premium_request/usage"
        HTTP.Query.form(GitHubContracts9.Organizations.Settings.Billing.PremiumRequest.Usage.Request.GetQuery.self)
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.PremiumRequest.Usage {
    public enum Request {}
}

extension GitHubContracts9.Organizations.Settings.Billing.PremiumRequest.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var year: Int64?
        public var month: Int64?
        public var day: Int64?
        public var user: Swift.String?
        public var model: Swift.String?
        public var product: Swift.String?

        public init(year: Int64? = nil, month: Int64? = nil, day: Int64? = nil, user: Swift.String? = nil, model: Swift.String? = nil, product: Swift.String? = nil) {
            self.year = year
            self.month = month
            self.day = day
            self.user = user
            self.model = model
            self.product = product
        }
    }
}
