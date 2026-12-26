public import Coder
public import GitHub
import GitHub_API_Contracts_8
public import GitHub_Types
public import GitHub_Types_2
public import IETF_RFC_3986

extension GitHub.Path.App.Hook {
    public struct Config: Sendable {
        package let contract: GitHubContracts.API
    }
}

extension GitHub.Path.App.Hook {
    public var config: GitHub.Path.App.Hook.Config { .init(contract: contract) }
}

extension GitHub.Path.App.Hook.Config {
    public func get() async throws(GitHub.Failure) -> GitHub.WebhookConfig { try await self.contract.app.hook.config.get() }

    public func update(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        contentType: Swift.String? = nil,
        secret: Swift.String? = nil,
        insecureSsl: GitHub.WebhookConfigInsecureSsl? = nil
    ) async throws(GitHub.Failure) -> GitHub.WebhookConfig {
        try await self.contract.app.hook.config.update(GitHubContracts8.App.Hook.Config.Request.Update(url: url, contentType: contentType, secret: secret, insecureSsl: insecureSsl))
    }
}
