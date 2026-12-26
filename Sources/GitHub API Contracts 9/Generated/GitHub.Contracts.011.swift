public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GitHubContracts9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CodesOfConduct: CodesOfConduct.Interface, Sendable {
        public protocol Interface {
            func list() async throws(GitHub.Failure) -> [GitHub.CodeOfConduct]
            func get(key: Swift.String) async throws(GitHub.Failure) -> GitHub.CodeOfConduct
        }
    }
}

extension GitHubContracts9.CodesOfConduct: HTTP.Interface {}

extension GitHubContracts9.CodesOfConduct.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "codes_of_conduct"
    }
}

extension GitHubContracts9.CodesOfConduct.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "codes_of_conduct"
        \.key
    }
}
