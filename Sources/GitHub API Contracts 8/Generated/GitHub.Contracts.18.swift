public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts8.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hook: Hook.Interface, Sendable {
        public protocol Interface {
            var config: GitHubContracts8.App.Hook.Config { get }
            var deliveries: GitHubContracts8.App.Hook.Deliveries { get }
        }
    }
}

extension GitHubContracts8.App.Hook: HTTP.Interface {}
