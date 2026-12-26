public import Coder
public import GitHub
public import GitHub_Types_2
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentSimple: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var id: Int64
        public var nodeId: Swift.String
        public var task: Swift.String
        public var environment: Swift.String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var statusesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var originalEnvironment: Swift.String?
        public var description: Swift.String?
        public var transientEnvironment: Bool?
        public var productionEnvironment: Bool?
        public var performedViaGithubApp: GitHub.NullableIntegration?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            id: Int64,
            nodeId: Swift.String,
            task: Swift.String,
            environment: Swift.String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            statusesUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            repositoryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            originalEnvironment: Swift.String? = nil,
            description: Swift.String? = nil,
            transientEnvironment: Bool? = nil,
            productionEnvironment: Bool? = nil,
            performedViaGithubApp: GitHub.NullableIntegration? = nil
        ) {
            self.url = url
            self.id = id
            self.nodeId = nodeId
            self.task = task
            self.environment = environment
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.statusesUrl = statusesUrl
            self.repositoryUrl = repositoryUrl
            self.originalEnvironment = originalEnvironment
            self.description = description
            self.transientEnvironment = transientEnvironment
            self.productionEnvironment = productionEnvironment
            self.performedViaGithubApp = performedViaGithubApp
        }
    }
}
