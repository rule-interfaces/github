public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts2.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            var api: GitHubContracts2.Orgs.Insights.Api { get }
        }
    }
}

extension GitHubContracts2.Orgs.Insights: HTTP.Interface {}
