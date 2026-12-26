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
import JSON

extension GitHubContracts7.Repos.Traffic {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String, _ query: GitHubContracts7.Repos.Traffic.Views.Request.GetQuery) async throws(GitHub.Failure) -> GitHub.ViewTraffic
        }
    }
}

extension GitHubContracts7.Repos.Traffic.Views: HTTP.Interface {}

extension GitHubContracts7.Repos.Traffic.Views.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "repos"
        \.owner
        \.repo
        "traffic/views"
        HTTP.Query.form(GitHubContracts7.Repos.Traffic.Views.Request.GetQuery.self)
    }
}

extension GitHubContracts7.Repos.Traffic.Views {
    public enum Request {}
}

extension GitHubContracts7.Repos.Traffic.Views.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var per: GitHubContracts7.Repos.Traffic.Views.Request.GetQuery.Per?

        public init(per: GitHubContracts7.Repos.Traffic.Views.Request.GetQuery.Per? = nil) {
            self.per = per
        }
    }
}

extension GitHubContracts7.Repos.Traffic.Views.Request.GetQuery.Per {
    public var description: Swift.String { rawValue }
}

extension GitHubContracts7.Repos.Traffic.Views.Request.GetQuery {
    public enum Per: Swift.String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
    }
}
