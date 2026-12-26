import Coder_Macros
public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts3.Orgs.PrivateRegistries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PublicKey: PublicKey.Interface, Sendable {
        public protocol Interface {
            func get(
                org: Swift.String
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply.GetHeaders, GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply.Get>
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.PublicKey: HTTP.Interface {}

extension GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "private-registries/public-key"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply.GetHeaders>,
                HTTP.Reply.JSON<GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply.Get.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply.GetHeaders.self),
                HTTP.Reply.JSON(GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply.Get.coder)
            ),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.PublicKey {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var keyId: Swift.String
        public var key: Swift.String

        public init(keyId: Swift.String, key: Swift.String) {
            self.keyId = keyId
            self.key = key
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply.GetHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}
