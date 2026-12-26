public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts10.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var visibility: GitHubContracts10.User.Email.Visibility { get }
        }
    }
}

extension GitHubContracts10.User.Email: HTTP.Interface {}
