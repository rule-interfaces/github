public import Form
public import Form_Macros
public import GitHub
public import GitHub_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts8.Agents.Repos.Automations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func replace(
                owner: Swift.String,
                repo: Swift.String,
                automationId: Swift.String,
                tagId: Swift.String,
                _ request: GitHubContracts8.Agents.Repos.Automations.Tags.Request.Replace
            ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Tags.Reply.Replace
            func delete(
                owner: Swift.String,
                repo: Swift.String,
                automationId: Swift.String,
                tagId: Swift.String,
                _ query: GitHubContracts8.Agents.Repos.Automations.Tags.Request.DeleteQuery
            ) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.Tags.Reply.Delete
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tags: HTTP.Interface {}

extension GitHubContracts8.Agents.Repos.Automations.Tags.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "agents/repos"
        \.owner
        \.repo
        "automations"
        \.automationId
        "tags"
        \.tagId
        HTTP.Body.json(GitHubContracts8.Agents.Repos.Automations.Tags.Request.Replace.self)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agents/repos"
        \.owner
        \.repo
        "automations"
        \.automationId
        "tags"
        \.tagId
        HTTP.Query.form(GitHubContracts8.Agents.Repos.Automations.Tags.Request.DeleteQuery.self)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tags {
    public enum Request {}
}

extension GitHubContracts8.Agents.Repos.Automations.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var expectedTagMembershipVersion: Swift.String

        public init(expectedTagMembershipVersion: Swift.String) {
            self.expectedTagMembershipVersion = expectedTagMembershipVersion
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var expectedTagMembershipVersion: Swift.String

        public init(expectedTagMembershipVersion: Swift.String) {
            self.expectedTagMembershipVersion = expectedTagMembershipVersion
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tags {
    public enum Reply {}
}

extension GitHubContracts8.Agents.Repos.Automations.Tags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var automationId: Swift.String
        public var tagIds: [Swift.String]
        public var unavailableTagIds: [Swift.String]
        public var version: Swift.String

        public init(automationId: Swift.String, tagIds: [Swift.String], unavailableTagIds: [Swift.String], version: Swift.String) {
            self.automationId = automationId
            self.tagIds = tagIds
            self.unavailableTagIds = unavailableTagIds
            self.version = version
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.Tags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var automationId: Swift.String
        public var tagIds: [Swift.String]
        public var unavailableTagIds: [Swift.String]
        public var version: Swift.String

        public init(automationId: Swift.String, tagIds: [Swift.String], unavailableTagIds: [Swift.String], version: Swift.String) {
            self.automationId = automationId
            self.tagIds = tagIds
            self.unavailableTagIds = unavailableTagIds
            self.version = version
        }
    }
}
