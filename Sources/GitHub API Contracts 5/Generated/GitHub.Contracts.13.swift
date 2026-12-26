public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts5.Repos.CodeScanning.Alerts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            func list(
                owner: Swift.String,
                repo: Swift.String,
                alertNumber: Int64,
                _ query: GitHubContracts5.Repos.CodeScanning.Alerts.Instances.Request.ListQuery
            ) async throws(GitHub.Failure) -> [GitHub.CodeScanningAlertInstanceList]
        }
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Instances: HTTP.Interface {}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Instances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "code-scanning/alerts"
        \.alertNumber
        "instances"
        HTTP.Query.form(GitHubContracts5.Repos.CodeScanning.Alerts.Instances.Request.ListQuery.self)
    }
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Instances {
    public enum Request {}
}

extension GitHubContracts5.Repos.CodeScanning.Alerts.Instances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var ref: Swift.String?
        public var pr: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil, ref: Swift.String? = nil, pr: Int64? = nil) {
            self.page = page
            self.perPage = perPage
            self.ref = ref
            self.pr = pr
        }
    }
}
