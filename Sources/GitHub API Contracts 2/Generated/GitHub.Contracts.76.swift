public import GitHub
public import GitHub_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension GitHubContracts2.Orgs.Migrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archive: Archive.Interface, Sendable {
        public protocol Interface {
            func get(org: Swift.String, migrationId: Int64) async throws(GitHub.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func delete(org: Swift.String, migrationId: Int64) async throws(GitHub.Failure)
        }
    }
}

extension GitHubContracts2.Orgs.Migrations.Archive: HTTP.Interface {}

extension GitHubContracts2.Orgs.Migrations.Archive.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "orgs"
        \.org
        "migrations"
        \.migrationId
        "archive"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, GitHub.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing(), redirects: true), or: GitHub.Failure.refusal)
    }
}

extension GitHubContracts2.Orgs.Migrations.Archive.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "orgs"
        \.org
        "migrations"
        \.migrationId
        "archive"
    }
}
