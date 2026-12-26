public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts1.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            var metadata: GitHubContracts1.Orgs.Artifacts.Metadata { get }
        }
    }
}

extension GitHubContracts1.Orgs.Artifacts: HTTP.Interface {}
