public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GitHubContracts2.Orgs.Copilot.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SelectedUsers: SelectedUsers.Interface, Sendable {
        public protocol Interface {
            func create(
                org: Swift.String,
                _ request: GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Request.Create
            ) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Reply.Create
            func delete(
                org: Swift.String,
                _ request: GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Request.Delete
            ) async throws(GitHub.Failure) -> GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Reply.Delete
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers: HTTP.Interface {}

extension GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "orgs"
        \.org
        "copilot/billing/selected_users"
        HTTP.Body.json(GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Request.Create.self)
    }
}

extension GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "copilot/billing/selected_users"
        HTTP.Body.json(GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Request.Delete.self)
    }
}

extension GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers {
    public enum Request {}
}

extension GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var selectedUsernames: [Swift.String]

        public init(selectedUsernames: [Swift.String]) {
            self.selectedUsernames = selectedUsernames
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var selectedUsernames: [Swift.String]

        public init(selectedUsernames: [Swift.String]) {
            self.selectedUsernames = selectedUsernames
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers {
    public enum Reply {}
}

extension GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var seatsCreated: Int64

        public init(seatsCreated: Int64) {
            self.seatsCreated = seatsCreated
        }
    }
}

extension GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var seatsCancelled: Int64

        public init(seatsCancelled: Int64) {
            self.seatsCancelled = seatsCancelled
        }
    }
}
