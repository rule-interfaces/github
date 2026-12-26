public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHubContracts10.Users.ProjectsV2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            var items: GitHubContracts10.Users.ProjectsV2.Views.Items { get }
        }
    }
}

extension GitHubContracts10.Users.ProjectsV2.Views: HTTP.Interface {}
