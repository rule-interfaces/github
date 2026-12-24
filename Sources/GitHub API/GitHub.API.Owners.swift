public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Owners: Owners.Interface, Sendable {
        public protocol Interface {
            func repositories(_ page: GitHub.API.Owner.Repositories) async throws(GitHub.API.Failure) -> GitHub.API.Owner.Repositories.Page
        }
    }
}

extension GitHub.API.Owners: HTTP.Interface {}
