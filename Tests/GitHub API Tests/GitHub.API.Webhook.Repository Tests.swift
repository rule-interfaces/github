import Testing

@testable import GitHub_API

@Suite
struct `GitHub.API.Webhook.Repository Tests` {
    static func body(_ action: String, _ repository: String = #""private":false,"visibility":"public","archived":false"#, changes: String = "") -> [UInt8] {
        Array(
            #"{"action":"\#(action)",\#(changes)"repository":{"id":42,"name":"widgets","full_name":"octo/widgets","description":"Widgets.",\#(repository)},"organization":{"login":"octo"}}"#
                .utf8
        )
    }

    static func event(
        _ action: GitHub.API.Webhook.Repository.Action,
        visibility: GitHub.API.Repository.Visibility = .public,
        archived: Bool = false,
        former: String? = nil
    ) -> GitHub.API.Webhook.Repository {
        .init(
            action: action,
            id: 42,
            slug: .init(owner: "octo", name: "widgets"),
            visibility: visibility,
            archived: archived,
            description: "Widgets.",
            former: former.flatMap { GitHub.API.Repository.Slug($0) }
        )
    }

    @Test(arguments: ["created", "deleted", "archived", "unarchived", "privatized", "publicized", "edited", "invented"])
    func `each action is read, one this package does not name included`(action: String) {
        #expect(GitHub.API.Webhook.Repository(Self.body(action)) == Self.event(.init(rawValue: action)))
    }

    @Test func `the visibility and the archived state are read, and a delivery that does not say is private`() {
        #expect(GitHub.API.Webhook.Repository(Self.body("privatized", #""private":true,"visibility":"private","archived":true"#)) == Self.event(.privatized, visibility: .private, archived: true))
        #expect(GitHub.API.Webhook.Repository(Self.body("created", #""private":true,"visibility":"internal""#)) == Self.event(.created, visibility: .internal))
        #expect(GitHub.API.Webhook.Repository(Self.body("created", #""archived":false"#)) == Self.event(.created, visibility: .private))
    }

    @Test func `a rename gives the earlier name and a transfer the earlier owner, a user or an organization`() {
        let renamed = Self.body("renamed", changes: #""changes":{"repository":{"name":{"from":"gadgets"}}},"#)
        #expect(GitHub.API.Webhook.Repository(renamed) == Self.event(.renamed, former: "octo/gadgets"))
        for kind in ["user", "organization"] {
            let transferred = Self.body("transferred", changes: #""changes":{"owner":{"from":{"\#(kind)":{"login":"hexo"}}}},"#)
            #expect(GitHub.API.Webhook.Repository(transferred) == Self.event(.transferred, former: "hexo/widgets"))
        }
    }

    @Test func `a delivery without an action, an id or a repository name GitHub writes is not read`() {
        #expect(GitHub.API.Webhook.Repository(Self.body("")) == nil)
        #expect(GitHub.API.Webhook.Repository(Array(#"{"action":"created","repository":{"full_name":"octo/widgets"}}"#.utf8)) == nil)
        #expect(GitHub.API.Webhook.Repository(Array(#"{"action":"created","repository":{"id":-1,"full_name":"octo/widgets"}}"#.utf8)) == nil)
        #expect(GitHub.API.Webhook.Repository(Array(#"{"action":"created","repository":{"id":42,"full_name":"octo/.."}}"#.utf8)) == nil)
        #expect(GitHub.API.Webhook.Repository(Array("not json".utf8)) == nil)
    }

    @Test func `a delivery is read as a repository event only when it is one, and signed`() throws {
        let delivery = `GitHub.API.Webhook Tests`.delivery(Self.body("created"), .repository)
        #expect(try delivery.repository(secret: "invented") == Self.event(.created))
        #expect(throws: GitHub.API.Webhook.Failure.mismatch) { try delivery.repository(secret: "other") }
        let push = `GitHub.API.Webhook Tests`.delivery(Self.body("created"), .push)
        #expect(throws: GitHub.API.Webhook.Failure.unreadable) { try push.repository(secret: "invented") }
    }
}
