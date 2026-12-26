public import Coder
public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_11
public import GitHub_Types
public import IETF_RFC_3339

extension GitHub.Path {
    public struct Versions: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var versions: GitHub.Path.Versions { .init(contract: contract) }
}

extension GitHub.Path.Versions {
    public func list() async throws(GitHub.Failure) -> [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>] { try await self.contract.versions.list() }
}
