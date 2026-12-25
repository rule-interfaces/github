public import Git
import JSON
import Product_Macro

extension GitHub.API.Webhook {
    // UNFROZEN: a GitHub API record; more of its fields may be read.
    @Memberwise
    public struct Run: Equatable, Hashable, Sendable {
        public let action: String
        public let repository: GitHub.API.Repository.Slug
        public let `private`: Bool
        public let id: GitHub.API.Workflow.Run.ID
        public let workflow: String
        public let address: String
        public let branch: Git.Branch?
        public let head: String
        public let event: String
        public let conclusion: String
    }
}

extension GitHub.API.Webhook.Run {
    public init?(_ body: [UInt8]) {
        guard let json = GitHub.API.Webhook.json(body) else { return nil }
        let run = json["workflow_run"]
        guard let repository = GitHub.API.Webhook.repository(json) else { return nil }
        let head = String(run["head_sha"])
        let workflow = String(run["name"])
        guard let id = Int64(run["id"]).flatMap({ UInt64(exactly: $0) }), !workflow.isEmpty, head.utf8.count == 40 || head.utf8.count == 64,
            head.utf8.allSatisfy({ ($0 >= 0x30 && $0 <= 0x39) || ($0 >= 0x61 && $0 <= 0x66) })
        else { return nil }
        self.init(
            action: String(json["action"]),
            repository: repository,
            private: Bool(json["repository"]["private"]) ?? true,
            id: .init(id),
            workflow: workflow,
            address: String(run["html_url"]),
            branch: Git.Branch(rawValue: String(run["head_branch"])),
            head: head,
            event: String(run["event"]),
            conclusion: String(run["conclusion"])
        )
    }
}
