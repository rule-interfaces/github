public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.User.Email {
    public struct Visibility: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.User.Email {
    public var visibility: GitHub.Path.User.Email.Visibility { .init(contract: contract) }
}

extension GitHub.Path.User.Email.Visibility {
    public func update(visibility: GitHubContracts10.User.Email.Visibility.Request.Update.Visibility) async throws(GitHub.Failure) -> [GitHub.Email] {
        try await self.contract.user.email.visibility.update(GitHubContracts10.User.Email.Visibility.Request.Update(visibility: visibility))
    }
}
