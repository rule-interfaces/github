public import GitHub
public import GitHub_API_Calls_1
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_1

extension GitHub.Path.Repos.Item.Pages {
    public struct PagesDeployment: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let pagesDeploymentId: GitHub.PagesDeploymentIdForm
    }
}

extension GitHub.Path.Repos.Item.Pages {
    public func pagesDeployment(_ pagesDeploymentId: GitHub.PagesDeploymentIdForm) -> GitHub.Path.Repos.Item.Pages.PagesDeployment {
        .init(contract: contract, owner: owner, repo: repo, pagesDeploymentId: pagesDeploymentId)
    }
}

extension GitHub.Path.Repos.Item.Pages.PagesDeployment {
    public func get() async throws(GitHub.Failure) -> GitHub.PagesDeploymentStatus {
        try await self.contract.repos.pages.deployments.get(owner: self.owner, repo: self.repo, pagesDeploymentId: self.pagesDeploymentId)
    }

    public func cancel() async throws(GitHub.Failure) { try await self.contract.repos.pages.deployments.cancel(owner: self.owner, repo: self.repo, pagesDeploymentId: self.pagesDeploymentId) }
}
