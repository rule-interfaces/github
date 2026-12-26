public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import GitHub
public import GitHub_Types
public import GitHub_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHubContracts3.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrivateRegistries: PrivateRegistries.Interface, Sendable {
        public protocol Interface {
            var publicKey: GitHubContracts3.Orgs.PrivateRegistries.PublicKey { get }
            func list(
                org: Swift.String,
                _ query: GitHubContracts3.Orgs.PrivateRegistries.Request.ListQuery
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts3.Orgs.PrivateRegistries.Reply.ListHeaders, GitHubContracts3.Orgs.PrivateRegistries.Reply.List>
            func create(
                org: Swift.String,
                _ request: GitHubContracts3.Orgs.PrivateRegistries.Request.Create
            ) async throws(GitHub.Failure) -> GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories
            func get(org: Swift.String, secretName: Swift.String) async throws(GitHub.Failure) -> GitHub.OrgPrivateRegistryConfiguration
            func update(org: Swift.String, secretName: Swift.String, _ request: GitHubContracts3.Orgs.PrivateRegistries.Request.Update) async throws(GitHub.Failure)
            func delete(org: Swift.String, secretName: Swift.String) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries: HTTP.Interface {}

extension GitHubContracts3.Orgs.PrivateRegistries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "private-registries"
        HTTP.Query.form(GitHubContracts3.Orgs.PrivateRegistries.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GitHubContracts3.Orgs.PrivateRegistries.Reply.ListHeaders>,
                HTTP.Reply.JSON<GitHubContracts3.Orgs.PrivateRegistries.Reply.List.Codec>
            >,
            GitHub.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(GitHubContracts3.Orgs.PrivateRegistries.Reply.ListHeaders.self), HTTP.Reply.JSON(GitHubContracts3.Orgs.PrivateRegistries.Reply.List.coder)),
            or: GitHub.Failure.refusal
        )
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "private-registries"
        HTTP.Body.json(GitHubContracts3.Orgs.PrivateRegistries.Request.Create.self)
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("orgs/{}/private-registries/public-key")
        "orgs"
        \.org
        "private-registries"
        \.secretName
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "orgs"
        \.org
        "private-registries"
        \.secretName
        HTTP.Body.json(GitHubContracts3.Orgs.PrivateRegistries.Request.Update.self)
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "private-registries"
        \.secretName
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries {
    public enum Request {}
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?

        public init(perPage: Int64? = nil, page: Int64? = nil) {
            self.perPage = perPage
            self.page = page
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var registryType: GitHubContracts3.Orgs.PrivateRegistries.Request.Create.RegistryType
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var visibility: GitHubContracts3.Orgs.PrivateRegistries.Request.Create.Visibility
        public var username: Swift.String?
        public var replacesBase: Bool?
        public var encryptedValue: Swift.String?
        public var keyId: Swift.String?
        public var selectedRepositoryIds: [Int64]?
        public var authType: GitHubContracts3.Orgs.PrivateRegistries.Request.Create.AuthType?
        public var tenantId: Swift.String?
        public var clientId: Swift.String?
        public var awsRegion: Swift.String?
        public var accountId: Swift.String?
        public var roleName: Swift.String?
        public var domain: Swift.String?
        public var domainOwner: Swift.String?
        public var jfrogOidcProviderName: Swift.String?
        public var audience: Swift.String?
        public var identityMappingName: Swift.String?
        public var namespace: Swift.String?
        public var serviceSlug: Swift.String?
        public var apiHost: Swift.String?
        public var workloadIdentityProvider: Swift.String?
        public var serviceAccount: Swift.String?

        public init(
            registryType: GitHubContracts3.Orgs.PrivateRegistries.Request.Create.RegistryType,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            visibility: GitHubContracts3.Orgs.PrivateRegistries.Request.Create.Visibility,
            username: Swift.String? = nil,
            replacesBase: Bool? = nil,
            encryptedValue: Swift.String? = nil,
            keyId: Swift.String? = nil,
            selectedRepositoryIds: [Int64]? = nil,
            authType: GitHubContracts3.Orgs.PrivateRegistries.Request.Create.AuthType? = nil,
            tenantId: Swift.String? = nil,
            clientId: Swift.String? = nil,
            awsRegion: Swift.String? = nil,
            accountId: Swift.String? = nil,
            roleName: Swift.String? = nil,
            domain: Swift.String? = nil,
            domainOwner: Swift.String? = nil,
            jfrogOidcProviderName: Swift.String? = nil,
            audience: Swift.String? = nil,
            identityMappingName: Swift.String? = nil,
            namespace: Swift.String? = nil,
            serviceSlug: Swift.String? = nil,
            apiHost: Swift.String? = nil,
            workloadIdentityProvider: Swift.String? = nil,
            serviceAccount: Swift.String? = nil
        ) {
            self.registryType = registryType
            self.url = url
            self.visibility = visibility
            self.username = username
            self.replacesBase = replacesBase
            self.encryptedValue = encryptedValue
            self.keyId = keyId
            self.selectedRepositoryIds = selectedRepositoryIds
            self.authType = authType
            self.tenantId = tenantId
            self.clientId = clientId
            self.awsRegion = awsRegion
            self.accountId = accountId
            self.roleName = roleName
            self.domain = domain
            self.domainOwner = domainOwner
            self.jfrogOidcProviderName = jfrogOidcProviderName
            self.audience = audience
            self.identityMappingName = identityMappingName
            self.namespace = namespace
            self.serviceSlug = serviceSlug
            self.apiHost = apiHost
            self.workloadIdentityProvider = workloadIdentityProvider
            self.serviceAccount = serviceAccount
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var registryType: GitHubContracts3.Orgs.PrivateRegistries.Request.Update.RegistryType?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var username: Swift.String?
        public var replacesBase: Bool?
        public var encryptedValue: Swift.String?
        public var keyId: Swift.String?
        public var visibility: GitHubContracts3.Orgs.PrivateRegistries.Request.Update.Visibility?
        public var selectedRepositoryIds: [Int64]?
        public var authType: GitHubContracts3.Orgs.PrivateRegistries.Request.Update.AuthType?
        public var tenantId: Swift.String?
        public var clientId: Swift.String?
        public var awsRegion: Swift.String?
        public var accountId: Swift.String?
        public var roleName: Swift.String?
        public var domain: Swift.String?
        public var domainOwner: Swift.String?
        public var jfrogOidcProviderName: Swift.String?
        public var audience: Swift.String?
        public var identityMappingName: Swift.String?
        public var namespace: Swift.String?
        public var serviceSlug: Swift.String?
        public var apiHost: Swift.String?
        public var workloadIdentityProvider: Swift.String?
        public var serviceAccount: Swift.String?

        public init(
            registryType: GitHubContracts3.Orgs.PrivateRegistries.Request.Update.RegistryType? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            username: Swift.String? = nil,
            replacesBase: Bool? = nil,
            encryptedValue: Swift.String? = nil,
            keyId: Swift.String? = nil,
            visibility: GitHubContracts3.Orgs.PrivateRegistries.Request.Update.Visibility? = nil,
            selectedRepositoryIds: [Int64]? = nil,
            authType: GitHubContracts3.Orgs.PrivateRegistries.Request.Update.AuthType? = nil,
            tenantId: Swift.String? = nil,
            clientId: Swift.String? = nil,
            awsRegion: Swift.String? = nil,
            accountId: Swift.String? = nil,
            roleName: Swift.String? = nil,
            domain: Swift.String? = nil,
            domainOwner: Swift.String? = nil,
            jfrogOidcProviderName: Swift.String? = nil,
            audience: Swift.String? = nil,
            identityMappingName: Swift.String? = nil,
            namespace: Swift.String? = nil,
            serviceSlug: Swift.String? = nil,
            apiHost: Swift.String? = nil,
            workloadIdentityProvider: Swift.String? = nil,
            serviceAccount: Swift.String? = nil
        ) {
            self.registryType = registryType
            self.url = url
            self.username = username
            self.replacesBase = replacesBase
            self.encryptedValue = encryptedValue
            self.keyId = keyId
            self.visibility = visibility
            self.selectedRepositoryIds = selectedRepositoryIds
            self.authType = authType
            self.tenantId = tenantId
            self.clientId = clientId
            self.awsRegion = awsRegion
            self.accountId = accountId
            self.roleName = roleName
            self.domain = domain
            self.domainOwner = domainOwner
            self.jfrogOidcProviderName = jfrogOidcProviderName
            self.audience = audience
            self.identityMappingName = identityMappingName
            self.namespace = namespace
            self.serviceSlug = serviceSlug
            self.apiHost = apiHost
            self.workloadIdentityProvider = workloadIdentityProvider
            self.serviceAccount = serviceAccount
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries {
    public enum Reply {}
}

extension GitHubContracts3.Orgs.PrivateRegistries.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var configurations: [GitHub.OrgPrivateRegistryConfiguration]

        public init(totalCount: Int64, configurations: [GitHub.OrgPrivateRegistryConfiguration]) {
            self.totalCount = totalCount
            self.configurations = configurations
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Reply.ListHeaders {
    public static var names: [Swift.String] { ["Link"] }
    public static var lists: [Swift.String] { [] }
    public static var prefixes: [Swift.String] { [] }

    public init(values: Values, prefixed: [Swift.String: [Swift.String: Swift.String]]) {
        self.init(link: values.link)
    }

    public var values: Values { .init(link: link) }

    public var prefixed: [Swift.String: [Swift.String: Swift.String]] { [:] }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Link")
        public var link: Swift.String?

        public init(link: Swift.String? = nil) {
            self.link = link
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request.Create.RegistryType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "maven_repository": .mavenRepository
            case "nuget_feed": .nugetFeed
            case "goproxy_server": .goproxyServer
            case "npm_registry": .npmRegistry
            case "rubygems_server": .rubygemsServer
            case "cargo_registry": .cargoRegistry
            case "composer_repository": .composerRepository
            case "docker_registry": .dockerRegistry
            case "git_source": .gitSource
            case "helm_registry": .helmRegistry
            case "hex_organization": .hexOrganization
            case "hex_repository": .hexRepository
            case "pub_repository": .pubRepository
            case "python_index": .pythonIndex
            case "terraform_registry": .terraformRegistry
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .mavenRepository: "maven_repository"
        case .nugetFeed: "nuget_feed"
        case .goproxyServer: "goproxy_server"
        case .npmRegistry: "npm_registry"
        case .rubygemsServer: "rubygems_server"
        case .cargoRegistry: "cargo_registry"
        case .composerRepository: "composer_repository"
        case .dockerRegistry: "docker_registry"
        case .gitSource: "git_source"
        case .helmRegistry: "helm_registry"
        case .hexOrganization: "hex_organization"
        case .hexRepository: "hex_repository"
        case .pubRepository: "pub_repository"
        case .pythonIndex: "python_index"
        case .terraformRegistry: "terraform_registry"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request.Create.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "private": .`private`
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .`private`: "private"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request.Create.AuthType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "token": .token
            case "username_password": .usernamePassword
            case "oidc_azure": .oidcAzure
            case "oidc_aws": .oidcAws
            case "oidc_jfrog": .oidcJfrog
            case "oidc_cloudsmith": .oidcCloudsmith
            case "oidc_gcp": .oidcGcp
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .token: "token"
        case .usernamePassword: "username_password"
        case .oidcAzure: "oidc_azure"
        case .oidcAws: "oidc_aws"
        case .oidcJfrog: "oidc_jfrog"
        case .oidcCloudsmith: "oidc_cloudsmith"
        case .oidcGcp: "oidc_gcp"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request.Create {
    public enum RegistryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mavenRepository
        case nugetFeed
        case goproxyServer
        case npmRegistry
        case rubygemsServer
        case cargoRegistry
        case composerRepository
        case dockerRegistry
        case gitSource
        case helmRegistry
        case hexOrganization
        case hexRepository
        case pubRepository
        case pythonIndex
        case terraformRegistry
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request.Create {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case `private`
        case selected
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request.Create {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case token
        case usernamePassword
        case oidcAzure
        case oidcAws
        case oidcJfrog
        case oidcCloudsmith
        case oidcGcp
        case anonymous
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request.Update.RegistryType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "maven_repository": .mavenRepository
            case "nuget_feed": .nugetFeed
            case "goproxy_server": .goproxyServer
            case "npm_registry": .npmRegistry
            case "rubygems_server": .rubygemsServer
            case "cargo_registry": .cargoRegistry
            case "composer_repository": .composerRepository
            case "docker_registry": .dockerRegistry
            case "git_source": .gitSource
            case "helm_registry": .helmRegistry
            case "hex_organization": .hexOrganization
            case "hex_repository": .hexRepository
            case "pub_repository": .pubRepository
            case "python_index": .pythonIndex
            case "terraform_registry": .terraformRegistry
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .mavenRepository: "maven_repository"
        case .nugetFeed: "nuget_feed"
        case .goproxyServer: "goproxy_server"
        case .npmRegistry: "npm_registry"
        case .rubygemsServer: "rubygems_server"
        case .cargoRegistry: "cargo_registry"
        case .composerRepository: "composer_repository"
        case .dockerRegistry: "docker_registry"
        case .gitSource: "git_source"
        case .helmRegistry: "helm_registry"
        case .hexOrganization: "hex_organization"
        case .hexRepository: "hex_repository"
        case .pubRepository: "pub_repository"
        case .pythonIndex: "python_index"
        case .terraformRegistry: "terraform_registry"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request.Update.Visibility {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "all": .all
            case "private": .`private`
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .all: "all"
        case .`private`: "private"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request.Update.AuthType {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "token": .token
            case "username_password": .usernamePassword
            case "oidc_azure": .oidcAzure
            case "oidc_aws": .oidcAws
            case "oidc_jfrog": .oidcJfrog
            case "oidc_cloudsmith": .oidcCloudsmith
            case "oidc_gcp": .oidcGcp
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .token: "token"
        case .usernamePassword: "username_password"
        case .oidcAzure: "oidc_azure"
        case .oidcAws: "oidc_aws"
        case .oidcJfrog: "oidc_jfrog"
        case .oidcCloudsmith: "oidc_cloudsmith"
        case .oidcGcp: "oidc_gcp"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request.Update {
    public enum RegistryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mavenRepository
        case nugetFeed
        case goproxyServer
        case npmRegistry
        case rubygemsServer
        case cargoRegistry
        case composerRepository
        case dockerRegistry
        case gitSource
        case helmRegistry
        case hexOrganization
        case hexRepository
        case pubRepository
        case pythonIndex
        case terraformRegistry
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request.Update {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case `private`
        case selected
        case other(Swift.String)
    }
}

extension GitHubContracts3.Orgs.PrivateRegistries.Request.Update {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case token
        case usernamePassword
        case oidcAzure
        case oidcAws
        case oidcJfrog
        case oidcCloudsmith
        case oidcGcp
        case anonymous
        case other(Swift.String)
    }
}
