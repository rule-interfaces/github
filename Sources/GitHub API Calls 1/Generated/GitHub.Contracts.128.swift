public import GitHub
import GitHub_API_Contracts_1
import GitHub_API_Contracts_12
public import GitHub_Types
public import GitHub_Types_2

extension GitHub.Path.Orgs.Item.Actions.Runners {
    public struct RegistrationToken: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
    }
}

extension GitHub.Path.Orgs.Item.Actions.Runners {
    public var registrationToken: GitHub.Path.Orgs.Item.Actions.Runners.RegistrationToken { .init(contract: contract, org: org) }
}

extension GitHub.Path.Orgs.Item.Actions.Runners.RegistrationToken {
    public func create() async throws(GitHub.Failure) -> GitHub.AuthenticationToken { try await self.contract.orgs.actions.runners.registrationToken.create(org: self.org) }
}
