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

extension GitHubContracts9.Organizations.Settings.Billing.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String, _ query: GitHubContracts9.Organizations.Settings.Billing.Usage.Summary.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.BillingUsageSummaryReportOrg
        }
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Usage.Summary: HTTP.Interface {}

extension GitHubContracts9.Organizations.Settings.Billing.Usage.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations"
        \.org
        "settings/billing/usage/summary"
        HTTP.Query.form(GitHubContracts9.Organizations.Settings.Billing.Usage.Summary.Request.GetQuery.self)
    }
}

extension GitHubContracts9.Organizations.Settings.Billing.Usage.Summary {
    public enum Request {}
}

extension GitHubContracts9.Organizations.Settings.Billing.Usage.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var year: Int64?
        public var month: Int64?
        public var day: Int64?
        public var repository: Swift.String?
        public var product: Swift.String?
        public var sku: Swift.String?

        public init(year: Int64? = nil, month: Int64? = nil, day: Int64? = nil, repository: Swift.String? = nil, product: Swift.String? = nil, sku: Swift.String? = nil) {
            self.year = year
            self.month = month
            self.day = day
            self.repository = repository
            self.product = product
            self.sku = sku
        }
    }
}
