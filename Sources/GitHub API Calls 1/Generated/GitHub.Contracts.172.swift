public import GitHub
public import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types

extension GitHub.Path.Orgs.Item.Artifacts.Item.Metadata {
    public struct StorageRecords: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let subjectDigest: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Artifacts.Item.Metadata {
    public var storageRecords: GitHub.Path.Orgs.Item.Artifacts.Item.Metadata.StorageRecords { .init(contract: contract, org: org, subjectDigest: subjectDigest) }
}

extension GitHub.Path.Orgs.Item.Artifacts.Item.Metadata.StorageRecords {
    public func list() async throws(GitHub.Failure) -> GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords.Reply.List {
        try await self.contract.orgs.artifacts.metadata.storageRecords.list(org: self.org, subjectDigest: self.subjectDigest)
    }
}
