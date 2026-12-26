public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts10.User.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Visibility: Visibility.Interface, Sendable {
        public protocol Interface {
            func update(_ request: GitHubContracts10.User.Email.Visibility.Request.Update) async throws(GitHub.Failure) -> [GitHub.Email]
        }
    }
}

extension GitHubContracts10.User.Email.Visibility: HTTP.Interface {}

extension GitHubContracts10.User.Email.Visibility.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "user/email/visibility"
        HTTP.Body.json(GitHubContracts10.User.Email.Visibility.Request.Update.self)
    }
}

extension GitHubContracts10.User.Email.Visibility {
    public enum Request {}
}

extension GitHubContracts10.User.Email.Visibility.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var visibility: GitHubContracts10.User.Email.Visibility.Request.Update.Visibility

        public init(visibility: GitHubContracts10.User.Email.Visibility.Request.Update.Visibility) {
            self.visibility = visibility
        }
    }
}

extension GitHubContracts10.User.Email.Visibility.Request.Update.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .`public`: "public"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension GitHubContracts10.User.Email.Visibility.Request.Update {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(Swift.String)
    }
}
