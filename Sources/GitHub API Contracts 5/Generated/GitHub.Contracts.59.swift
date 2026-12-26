public import GitHub
public import GitHub_Types
public import GitHub_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension GitHubContracts5.Repos.Dependabot.Updates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MultiEcosystemGroups: MultiEcosystemGroups.Interface, Sendable {
        public protocol Interface {
            func update(
                owner: Swift.String,
                repo: Swift.String,
                groupName: Swift.String
            ) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, GitHub.DependabotMultiEcosystemGroupUpdate>
        }
    }
}

extension GitHubContracts5.Repos.Dependabot.Updates.MultiEcosystemGroups: HTTP.Interface {}

extension GitHubContracts5.Repos.Dependabot.Updates.MultiEcosystemGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "repos"
        \.owner
        \.repo
        "dependabot/updates/multi-ecosystem-groups"
        \.groupName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<GitHub.DependabotMultiEcosystemGroupUpdate.Codec>>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(GitHub.DependabotMultiEcosystemGroupUpdate.coder)), or: GitHub.Failure.refusal)
    }
}
