public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Pages {
    public struct Deployments: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
    }
}

extension GitHub.Path.Repos.Item.Pages {
    public var deployments: GitHub.Path.Repos.Item.Pages.Deployments { .init(contract: contract, owner: owner, repo: repo) }
}

extension GitHub.Path.Repos.Item.Pages.Deployments {
    public func create(
        pagesBuildVersion: Swift.String,
        oidcToken: Swift.String,
        artifactId: Double? = nil,
        artifactUrl: Swift.String? = nil,
        environment: Swift.String? = nil
    ) async throws(GitHub.Failure) -> GitHub.PageDeployment {
        try await self.contract.repos.pages.deployments.create(
            owner: self.owner,
            repo: self.repo,
            GitHubContracts6.Repos.Pages.Deployments.Request.Create(
                pagesBuildVersion: pagesBuildVersion,
                oidcToken: oidcToken,
                artifactId: artifactId,
                artifactUrl: artifactUrl,
                environment: environment
            )
        )
    }
}
