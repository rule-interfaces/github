public import Coder
public import GitHub
public import GitHub_API_Calls_1
public import GitHub_API_Calls_2
import GitHub_API_Contracts_12
import GitHub_API_Contracts_6
public import GitHub_Types
public import GitHub_Types_2
public import IETF_RFC_3986

extension GitHub.Path.Repos.Item.Hook {
    public struct Config: Sendable {
        package let contract: GitHubContracts.API
        package let owner: Swift.String
        package let repo: Swift.String
        package let hookId: Int64
    }
}

extension GitHub.Path.Repos.Item.Hook {
    public var config: GitHub.Path.Repos.Item.Hook.Config { .init(contract: contract, owner: owner, repo: repo, hookId: hookId) }
}

extension GitHub.Path.Repos.Item.Hook.Config {
    public func get() async throws(GitHub.Failure) -> GitHub.WebhookConfig { try await self.contract.repos.hooks.config.get(owner: self.owner, repo: self.repo, hookId: self.hookId) }

    public func update(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        contentType: Swift.String? = nil,
        secret: Swift.String? = nil,
        insecureSsl: GitHub.WebhookConfigInsecureSsl? = nil
    ) async throws(GitHub.Failure) -> GitHub.WebhookConfig {
        try await self.contract.repos.hooks.config.update(
            owner: self.owner,
            repo: self.repo,
            hookId: self.hookId,
            GitHubContracts6.Repos.Hooks.Config.Request.Update(url: url, contentType: contentType, secret: secret, insecureSsl: insecureSsl)
        )
    }
}
