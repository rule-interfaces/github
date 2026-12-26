public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Contracts_12
public import GitHub_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension GitHub.Path {
    public struct TemplateRepo: Sendable {
        package let contract: GitHubContracts.API
        package let templateOwner: Swift.String
        package let templateRepo: Swift.String
    }
}

extension GitHub.Path {
    public func templateRepo(_ templateOwner: Swift.String, _ templateRepo: Swift.String) -> GitHub.Path.TemplateRepo {
        .init(contract: contract, templateOwner: templateOwner, templateRepo: templateRepo)
    }
}

extension GitHub.Path.TemplateRepo {
    public func generate(
        name: Swift.String,
        owner: Swift.String? = nil,
        description: Swift.String? = nil,
        includeAllBranches: Bool? = nil,
        private: Bool? = nil,
        customProperties: JSON? = nil
    ) async throws(GitHub.Failure) -> GitHub.FullRepository {
        try await self.contract.repos.generate(
            templateOwner: self.templateOwner,
            templateRepo: self.templateRepo,
            GitHubContracts12.Repos.Request.Generate(name: name, owner: owner, description: description, includeAllBranches: includeAllBranches, private: `private`, customProperties: customProperties)
        ).body
    }

    public func generateReply(
        name: Swift.String,
        owner: Swift.String? = nil,
        description: Swift.String? = nil,
        includeAllBranches: Bool? = nil,
        private: Bool? = nil,
        customProperties: JSON? = nil
    ) async throws(GitHub.Failure) -> HTTP.Reply.Message<GitHubContracts12.Repos.Reply.GenerateHeaders, GitHub.FullRepository> {
        try await self.contract.repos.generate(
            templateOwner: self.templateOwner,
            templateRepo: self.templateRepo,
            GitHubContracts12.Repos.Request.Generate(name: name, owner: owner, description: description, includeAllBranches: includeAllBranches, private: `private`, customProperties: customProperties)
        )
    }
}
