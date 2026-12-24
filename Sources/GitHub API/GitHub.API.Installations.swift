public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Installations: Installations.Interface, Sendable {
        public protocol Interface {
            func organization(_ name: GitHub.API.Organization.Name) async throws(GitHub.API.Failure) -> GitHub.API.Installation

            func user(_ login: GitHub.API.User.Login) async throws(GitHub.API.Failure) -> GitHub.API.Installation

            func mint(installation: GitHub.API.Installation.ID, permissions: GitHub.API.Installation.Permissions) async throws(GitHub.API.Failure) -> GitHub.API.Installation.Token

            func repositories(
                _ page: GitHub.API.Installation.Repositories
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.Installation.Repositories, GitHub.API.Repository.Summary>
        }
    }
}

extension GitHub.API.Installations: HTTP.Interface {}
