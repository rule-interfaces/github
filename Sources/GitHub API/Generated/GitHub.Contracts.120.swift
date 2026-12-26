public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_10
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path {
    public struct User: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path {
    public var user: GitHub.Path.User { .init(contract: contract) }
}

extension GitHub.Path.User {
    public func get() async throws(GitHub.Failure) -> GitHubContracts10.User.Reply.Get { try await self.contract.user.get() }

    public func update(
        name: Swift.String? = nil,
        email: Swift.String? = nil,
        blog: Swift.String? = nil,
        twitterUsername: Swift.String? = nil,
        company: Swift.String? = nil,
        location: Swift.String? = nil,
        hireable: Bool? = nil,
        bio: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.PrivateUser {
        try await self.contract.user.update(
            GitHubContracts10.User.Request.Update(name: name, email: email, blog: blog, twitterUsername: twitterUsername, company: company, location: location, hireable: hireable, bio: bio)
        )
    }
}
