public import Coder
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339

extension GitHubContracts11 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list() async throws(GitHub.Failure) -> [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]
        }
    }
}

extension GitHubContracts11.Versions: HTTP.Interface {}

extension GitHubContracts11.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "versions"
    }
}
