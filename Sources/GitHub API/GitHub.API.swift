public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var organizations: GitHub.API.Organizations { get }
            var owners: GitHub.API.Owners { get }
            var repositories: GitHub.API.Repositories { get }
            var branches: GitHub.API.Branches { get }
            var issues: GitHub.API.Issues { get }
            var workflows: GitHub.API.Workflows { get }
            var user: GitHub.API.User.API { get }
            var projects: GitHub.API.Projects { get }
            var oauth: GitHub.API.OAuth.API { get }
        }
    }
}

extension GitHub.API: HTTP.Interface {}
