public import Coder
public import GitHub
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgPrivateRegistryConfigurationWithSelectedRepositories: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var registryType: GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories.RegistryType
        public var visibility: GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories.Visibility
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var authType: GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories.AuthType?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var username: Swift.String?
        public var replacesBase: Bool?
        public var selectedRepositoryIds: [Int64]?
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
            name: Swift.String,
            registryType: GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories.RegistryType,
            visibility: GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories.Visibility,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            authType: GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories.AuthType? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            username: Swift.String? = nil,
            replacesBase: Bool? = nil,
            selectedRepositoryIds: [Int64]? = nil,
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
            self.name = name
            self.registryType = registryType
            self.visibility = visibility
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.authType = authType
            self.url = url
            self.username = username
            self.replacesBase = replacesBase
            self.selectedRepositoryIds = selectedRepositoryIds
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

extension GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories.RegistryType {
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

extension GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories.AuthType {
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

extension GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories.Visibility {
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

extension GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories {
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

extension GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories {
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

extension GitHub.OrgPrivateRegistryConfigurationWithSelectedRepositories {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case `private`
        case selected
        case other(Swift.String)
    }
}
