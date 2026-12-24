public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub.API.User {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            func profile() async throws(GitHub.API.Failure) -> GitHub.API.User.Profile

            func account(_ id: GitHub.API.User.ID) async throws(GitHub.API.Failure) -> GitHub.API.User.Profile

            func emails() async throws(GitHub.API.Failure) -> GitHub.API.Items<GitHub.API.User.Email>

            func repositories(
                _ page: GitHub.API.User.Repositories
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.User.Repositories, GitHub.API.Repository.Metadata>
        }
    }
}

extension GitHub.API.User.API: HTTP.Interface {}
