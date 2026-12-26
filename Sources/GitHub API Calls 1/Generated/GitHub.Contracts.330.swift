public import Coder
public import GitHub
import GitHub_API_Contracts_12
import GitHub_API_Contracts_2
public import GitHub_Types
public import GitHub_Types_2
public import IETF_RFC_3986

extension GitHub.Path.Orgs.Item.Hook {
    public struct Config: Sendable {
        package let contract: GitHubContracts.API
        package let org: Swift.String
        package let hookId: Int64
    }
}

extension GitHub.Path.Orgs.Item.Hook {
    public var config: GitHub.Path.Orgs.Item.Hook.Config { .init(contract: contract, org: org, hookId: hookId) }
}

extension GitHub.Path.Orgs.Item.Hook.Config {
    public func get() async throws(GitHub.Failure) -> GitHub.WebhookConfig { try await self.contract.orgs.hooks.config.get(org: self.org, hookId: self.hookId) }

    public func update(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        contentType: Swift.String? = nil,
        secret: Swift.String? = nil,
        insecureSsl: GitHub.WebhookConfigInsecureSsl? = nil
    ) async throws(GitHub.Failure) -> GitHub.WebhookConfig {
        try await self.contract.orgs.hooks.config.update(
            org: self.org,
            hookId: self.hookId,
            GitHubContracts2.Orgs.Hooks.Config.Request.Update(url: url, contentType: contentType, secret: secret, insecureSsl: insecureSsl)
        )
    }
}
