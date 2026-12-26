public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Networks: Networks.Interface, Sendable {
        public protocol Interface {
            var events: GitHubContracts9.Networks.Events { get }
        }
    }
}

extension GitHubContracts9.Networks: HTTP.Interface {}
