public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var cache: GitHubContracts9.Organizations.Actions.Cache { get }
        }
    }
}

extension GitHubContracts9.Organizations.Actions: HTTP.Interface {}
