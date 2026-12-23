public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Installations: Installations.Interface, Sendable {
        public protocol Interface {
            func organization(_ name: GitHub.Organization.Name) async throws(GitHub.Failure) -> GitHub.Installation

            func user(_ login: GitHub.User.Login) async throws(GitHub.Failure) -> GitHub.Installation

            func mint(installation: GitHub.Installation.ID, permissions: GitHub.Installation.Permissions) async throws(GitHub.Failure) -> GitHub.Installation.Token

            func repositories(
                _ page: GitHub.Installation.Repositories
            ) async throws(GitHub.Failure) -> GitHub.List<GitHub.Installation.Repositories, GitHub.Repository.Summary>
        }
    }
}

extension GitHub.Installations: HTTP.Interface {}
