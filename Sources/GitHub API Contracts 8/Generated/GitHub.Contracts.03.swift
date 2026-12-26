public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts8.Agents.Repos.Automations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AvailableTools: AvailableTools.Interface, Sendable {
        public protocol Interface {
            func get(owner: Swift.String, repo: Swift.String) async throws(GitHub.Failure) -> GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTools: HTTP.Interface {}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTools.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/repos"
        \.owner
        \.repo
        "automations/available-tools"
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTools {
    public enum Reply {}
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var toolGroups: [GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.ToolGroups]
        public var mcpServers: [GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.McpServers]

        public init(
            toolGroups: [GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.ToolGroups],
            mcpServers: [GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.McpServers]
        ) {
            self.toolGroups = toolGroups
            self.mcpServers = mcpServers
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.ToolGroups.Tools.Scope {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.ToolGroups.Tools {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case other(Swift.String)
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.ToolGroups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tools: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var title: Swift.String
        public var description: Swift.String
        public var scope: GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.ToolGroups.Tools.Scope?

        public init(id: Swift.String, title: Swift.String, description: Swift.String, scope: GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.ToolGroups.Tools.Scope? = nil) {
            self.id = id
            self.title = title
            self.description = description
            self.scope = scope
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.McpServers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tools: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String

        public init(id: Swift.String) {
            self.id = id
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolGroups: Hashable, Sendable, JSON.Coded {
        public var id: Swift.String
        public var title: Swift.String
        public var tools: [GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.ToolGroups.Tools]

        public init(id: Swift.String, title: Swift.String, tools: [GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.ToolGroups.Tools]) {
            self.id = id
            self.title = title
            self.tools = tools
        }
    }
}

extension GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpServers: Hashable, Sendable, JSON.Coded {
        public var name: Swift.String
        public var tools: [GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.McpServers.Tools]
        public var supportsWildcard: Bool

        public init(name: Swift.String, tools: [GitHubContracts8.Agents.Repos.Automations.AvailableTools.Reply.Get.McpServers.Tools], supportsWildcard: Bool) {
            self.name = name
            self.tools = tools
            self.supportsWildcard = supportsWildcard
        }
    }
}
