public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub.API.OAuth {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            func exchange(_ exchange: GitHub.API.OAuth.Exchange) async throws(GitHub.API.Failure) -> GitHub.API.OAuth.Token
        }
    }
}

extension GitHub.API.OAuth.API: HTTP.Interface {}
