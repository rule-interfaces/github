public import Coder
public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import IETF_RFC_3986

extension GitHub.Path.Orgs.Item.Artifacts.Metadata {
    public struct StorageRecord: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Artifacts.Metadata {
    public var storageRecord: GitHub.Path.Orgs.Item.Artifacts.Metadata.StorageRecord { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Artifacts.Metadata.StorageRecord {
    public func create(
        name: Swift.String,
        digest: Swift.String,
        registryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        version: Swift.String? = nil,
        artifactUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        path: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        repository: Swift.String? = nil,
        status: GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Request.Create.Status? = nil,
        githubRepository: Swift.String? = nil,
        returnRecords: Bool? = nil
    ) async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Reply.Create {
        try await self.contract.orgs.artifacts.metadata.storageRecord.create(
            org: self.org,
            GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Request.Create(
                name: name,
                digest: digest,
                registryUrl: registryUrl,
                version: version,
                artifactUrl: artifactUrl,
                path: path,
                repository: repository,
                status: status,
                githubRepository: githubRepository,
                returnRecords: returnRecords
            )
        )
    }
}
