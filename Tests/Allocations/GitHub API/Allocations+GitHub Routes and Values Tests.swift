#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API
    import HTTP
    import HTTP_Router
    import IETF_RFC_3986
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `GitHub routes counted by hand`() {
            Self.record("GitHub.API.Branches.Compare.route", expected: 9) { Benchmark.consume(GitHub.API.Branches.Compare.route) }
            Self.record("GitHub.API.Branches.Delete.route", expected: 14) { Benchmark.consume(GitHub.API.Branches.Delete.route) }
            Self.record("GitHub.API.Branches.Head.route", expected: 14) { Benchmark.consume(GitHub.API.Branches.Head.route) }
            Self.record("GitHub.API.Branches.List.route", expected: 9) { Benchmark.consume(GitHub.API.Branches.List.route) }
            Self.record("GitHub.API.Issues.Comment.route", expected: 19) { Benchmark.consume(GitHub.API.Issues.Comment.route) }
            Self.record("GitHub.API.Issues.Comments.route", expected: 9) { Benchmark.consume(GitHub.API.Issues.Comments.route) }
            Self.record("GitHub.API.Issues.Open.route", expected: 14) { Benchmark.consume(GitHub.API.Issues.Open.route) }
            Self.record("GitHub.API.Issues.Update.route", expected: 16) { Benchmark.consume(GitHub.API.Issues.Update.route) }
            Self.record("GitHub.API.OAuth.API.Exchange.route", expected: 11) { Benchmark.consume(GitHub.API.OAuth.API.Exchange.route) }
            Self.record("GitHub.API.Organizations.Repositories.route", expected: 6) { Benchmark.consume(GitHub.API.Organizations.Repositories.route) }
            Self.record("GitHub.API.Projects.Add.route", expected: 9) { Benchmark.consume(GitHub.API.Projects.Add.route) }
            Self.record("GitHub.API.Repositories.Clones.route", expected: 14) { Benchmark.consume(GitHub.API.Repositories.Clones.route) }
            Self.record("GitHub.API.Repositories.Content.route", expected: 14) { Benchmark.consume(GitHub.API.Repositories.Content.route) }
            Self.record("GitHub.API.Repositories.Metadata.route", expected: 9) { Benchmark.consume(GitHub.API.Repositories.Metadata.route) }
            Self.record("GitHub.API.Repositories.Paths.route", expected: 12) { Benchmark.consume(GitHub.API.Repositories.Paths.route) }
            Self.record("GitHub.API.Repositories.Referrers.route", expected: 12) { Benchmark.consume(GitHub.API.Repositories.Referrers.route) }
            Self.record("GitHub.API.Repositories.Stargazers.route", expected: 11) { Benchmark.consume(GitHub.API.Repositories.Stargazers.route) }
            Self.record("GitHub.API.Repositories.Views.route", expected: 14) { Benchmark.consume(GitHub.API.Repositories.Views.route) }
            Self.record("GitHub.API.User.API.Emails.route", expected: 7) { Benchmark.consume(GitHub.API.User.API.Emails.route) }
            Self.record("GitHub.API.User.API.Profile.route", expected: 7) { Benchmark.consume(GitHub.API.User.API.Profile.route) }
            Self.record("GitHub.API.User.API.Repositories.route", expected: 6) { Benchmark.consume(GitHub.API.User.API.Repositories.route) }
            Self.record("GitHub.API.Webhook.Deliver.route", expected: 12) { Benchmark.consume(GitHub.API.Webhook.Deliver.route) }
            Self.record("GitHub.API.Workflows.Dispatch.route", expected: 19) { Benchmark.consume(GitHub.API.Workflows.Dispatch.route) }
            Self.record("GitHub.API.Workflows.Jobs.route", expected: 9) { Benchmark.consume(GitHub.API.Workflows.Jobs.route) }
            Self.record("GitHub.API.Workflows.Log.route", expected: 17) { Benchmark.consume(GitHub.API.Workflows.Log.route) }
            Self.record("GitHub.API.Workflows.Summary.route", expected: 14) { Benchmark.consume(GitHub.API.Workflows.Summary.route) }
        }

        @Test
        func `GitHub JSON values counted by hand`() {
            let comparison = GitHub.API.Branch.Comparison(ahead: 1, behind: 1)
            Self.record("GitHub.API.Branch.Comparison.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(comparison, by: GitHub.API.Branch.Comparison.coder)) }
            let change = GitHub.API.Issue.Change(state: .open)
            Self.record("GitHub.API.Issue.Change.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(change, by: GitHub.API.Issue.Change.coder)) }
            let draft = GitHub.API.Issue.Draft(title: "a", body: "a")
            Self.record("GitHub.API.Issue.Draft.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(draft, by: GitHub.API.Issue.Draft.coder)) }
            let note = GitHub.API.Issue.Note(body: "a")
            Self.record("GitHub.API.Issue.Note.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(note, by: GitHub.API.Issue.Note.coder)) }
            let summary = GitHub.API.Issue.Summary(number: 1, nodeID: "a", title: "a", state: .open)
            Self.record("GitHub.API.Issue.Summary.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(summary, by: GitHub.API.Issue.Summary.coder)) }
            let message = GitHub.API.Message(message: "a")
            Self.record("GitHub.API.Message.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(message, by: GitHub.API.Message.coder)) }
            let exchange = GitHub.API.OAuth.Exchange(client: "a", secret: "a", code: "a")
            Self.record("GitHub.API.OAuth.Exchange.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(exchange, by: GitHub.API.OAuth.Exchange.coder)) }
            let token = GitHub.API.OAuth.Token(value: "a", type: "a", scope: "a")
            Self.record("GitHub.API.OAuth.Token.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(token, by: GitHub.API.OAuth.Token.coder)) }
            let addition = GitHub.API.Project.Addition(project: "a", content: "a")
            Self.record("GitHub.API.Project.Addition.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(addition, by: GitHub.API.Project.Addition.coder)) }
            let item = GitHub.API.Project.Item(id: "a")
            Self.record("GitHub.API.Project.Item.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(item, by: GitHub.API.Project.Item.coder)) }
            let referrer = GitHub.API.Traffic.Referrer(referrer: "a", count: 1, uniques: 1)
            Self.record("GitHub.API.Traffic.Referrer.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(referrer, by: GitHub.API.Traffic.Referrer.coder)) }
            let job = GitHub.API.Workflow.Run.Job(name: "a")
            Self.record("GitHub.API.Workflow.Run.Job.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(job, by: GitHub.API.Workflow.Run.Job.coder)) }
            let trigger = GitHub.API.Workflow.Trigger(branch: "a")
            Self.record("GitHub.API.Workflow.Trigger.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(trigger, by: GitHub.API.Workflow.Trigger.coder)) }
        }

        @Test
        func `GitHub routes that hold their literal path parts`() {
            Self.record("GitHub.API.Installations.Mint.route", expected: 3) { Benchmark.consume(GitHub.API.Installations.Mint.route) }
            Self.record("GitHub.API.Installations.Organization.route", expected: 3) { Benchmark.consume(GitHub.API.Installations.Organization.route) }
            Self.record("GitHub.API.Installations.Repositories.route", expected: 1) { Benchmark.consume(GitHub.API.Installations.Repositories.route) }
            Self.record("GitHub.API.Installations.User.route", expected: 3) { Benchmark.consume(GitHub.API.Installations.User.route) }
            Self.record("GitHub.API.Issues.List.route", expected: 2) { Benchmark.consume(GitHub.API.Issues.List.route) }
            Self.record("GitHub.API.Issues.Read.route", expected: 3) { Benchmark.consume(GitHub.API.Issues.Read.route) }
            Self.record("GitHub.API.Organizations.Protect.route", expected: 3) { Benchmark.consume(GitHub.API.Organizations.Protect.route) }
            Self.record("GitHub.API.Organizations.Replace.route", expected: 3) { Benchmark.consume(GitHub.API.Organizations.Replace.route) }
            Self.record("GitHub.API.Organizations.Rulesets.route", expected: 3) { Benchmark.consume(GitHub.API.Organizations.Rulesets.route) }
            Self.record("GitHub.API.Owners.Repositories.route", expected: 2) { Benchmark.consume(GitHub.API.Owners.Repositories.route) }
            Self.record("GitHub.API.Repositories.Authors.route", expected: 2) { Benchmark.consume(GitHub.API.Repositories.Authors.route) }
            Self.record("GitHub.API.Repositories.Collaborator.route", expected: 3) { Benchmark.consume(GitHub.API.Repositories.Collaborator.route) }
            Self.record("GitHub.API.Repositories.Commit.route", expected: 3) { Benchmark.consume(GitHub.API.Repositories.Commit.route) }
            Self.record("GitHub.API.Repositories.Commits.route", expected: 2) { Benchmark.consume(GitHub.API.Repositories.Commits.route) }
            Self.record("GitHub.API.Repositories.Invite.route", expected: 3) { Benchmark.consume(GitHub.API.Repositories.Invite.route) }
            Self.record("GitHub.API.Repositories.Protect.route", expected: 3) { Benchmark.consume(GitHub.API.Repositories.Protect.route) }
            Self.record("GitHub.API.Repositories.Range.route", expected: 2) { Benchmark.consume(GitHub.API.Repositories.Range.route) }
            Self.record("GitHub.API.Repositories.Remove.route", expected: 3) { Benchmark.consume(GitHub.API.Repositories.Remove.route) }
            Self.record("GitHub.API.Repositories.Replace.route", expected: 3) { Benchmark.consume(GitHub.API.Repositories.Replace.route) }
            Self.record("GitHub.API.Repositories.Report.route", expected: 3) { Benchmark.consume(GitHub.API.Repositories.Report.route) }
            Self.record("GitHub.API.Repositories.Reporting.route", expected: 3) { Benchmark.consume(GitHub.API.Repositories.Reporting.route) }
            Self.record("GitHub.API.Repositories.Ruleset.route", expected: 3) { Benchmark.consume(GitHub.API.Repositories.Ruleset.route) }
            Self.record("GitHub.API.Repositories.Rules.route", expected: 3) { Benchmark.consume(GitHub.API.Repositories.Rules.route) }
            Self.record("GitHub.API.Repositories.Rulesets.route", expected: 3) { Benchmark.consume(GitHub.API.Repositories.Rulesets.route) }
            Self.record("GitHub.API.Repositories.Update.route", expected: 2) { Benchmark.consume(GitHub.API.Repositories.Update.route) }
            Self.record("GitHub.API.Repositories.Zipball.route", expected: 3) { Benchmark.consume(GitHub.API.Repositories.Zipball.route) }
            Self.record("GitHub.API.User.API.Account.route", expected: 2) { Benchmark.consume(GitHub.API.User.API.Account.route) }
            Self.record("GitHub.API.Workflows.Branch.route", expected: 2) { Benchmark.consume(GitHub.API.Workflows.Branch.route) }
            Self.record("GitHub.API.Workflows.List.route", expected: 2) { Benchmark.consume(GitHub.API.Workflows.List.route) }
            Self.record("GitHub.API.Workflows.Runs.route", expected: 2) { Benchmark.consume(GitHub.API.Workflows.Runs.route) }
        }

        @Test
        func `GitHub JSON shapes, which hold their members`() {
            Self.record("GitHub.API.Installation.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Installation.Coder().shape) }
            Self.record("GitHub.API.Installation.Token.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Installation.Token.Coder().shape) }
            Self.record("GitHub.API.Branch.Comparison.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Branch.Comparison.Coder().shape) }
            Self.record("GitHub.API.Branch.Head.Coder.shape", expected: 8) { Benchmark.consume(GitHub.API.Branch.Head.Coder().shape) }
            Self.record("GitHub.API.Branch.Summary.Coder.shape", expected: 4) { Benchmark.consume(GitHub.API.Branch.Summary.Coder().shape) }
            Self.record("GitHub.API.Commit.Author.Coder.shape", expected: 7) { Benchmark.consume(GitHub.API.Commit.Author.Coder().shape) }
            Self.record("GitHub.API.Commit.Authors.Answer.Coder.shape", expected: 19) { Benchmark.consume(GitHub.API.Commit.Authors.Answer.Coder().shape) }
            Self.record("GitHub.API.Commit.Authors.Coder.shape", expected: 5) { Benchmark.consume(GitHub.API.Commit.Authors.Coder().shape) }
            Self.record("GitHub.API.Commit.Authorship.Coder.shape", expected: 12) { Benchmark.consume(GitHub.API.Commit.Authorship.Coder().shape) }
            Self.record("GitHub.API.Commit.Coder.shape", expected: 11) { Benchmark.consume(GitHub.API.Commit.Coder().shape) }
            Self.record("GitHub.API.Issue.Change.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Issue.Change.Coder().shape) }
            Self.record("GitHub.API.Issue.Comments.Entry.Coder.shape", expected: 10) { Benchmark.consume(GitHub.API.Issue.Comments.Entry.Coder().shape) }
            Self.record("GitHub.API.Issue.Draft.Coder.shape", expected: 4) { Benchmark.consume(GitHub.API.Issue.Draft.Coder().shape) }
            Self.record("GitHub.API.Issue.Listing.Entry.Coder.shape", expected: 11) { Benchmark.consume(GitHub.API.Issue.Listing.Entry.Coder().shape) }
            Self.record("GitHub.API.Issue.Note.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Issue.Note.Coder().shape) }
            Self.record("GitHub.API.Issue.Summary.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Issue.Summary.Coder().shape) }
            Self.record("GitHub.API.Items.Coder.shape", expected: 3) { Benchmark.consume(GitHub.API.Items<GitHub.API.Ruleset>.Coder().shape) }
            Self.record("GitHub.API.Message.Coder.shape", expected: 4) { Benchmark.consume(GitHub.API.Message.Coder().shape) }
            Self.record("GitHub.API.OAuth.Exchange.Coder.shape", expected: 4) { Benchmark.consume(GitHub.API.OAuth.Exchange.Coder().shape) }
            Self.record("GitHub.API.OAuth.Token.Coder.shape", expected: 3) { Benchmark.consume(GitHub.API.OAuth.Token.Coder().shape) }
            Self.record("GitHub.API.Owner.Repositories.Coder.shape", expected: 6) { Benchmark.consume(GitHub.API.Owner.Repositories.Coder().shape) }
            Self.record("GitHub.API.Owner.Repositories.Page.Coder.shape", expected: 18) { Benchmark.consume(GitHub.API.Owner.Repositories.Page.Coder().shape) }
            Self.record("GitHub.API.Owner.Summary.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Owner.Summary.Coder().shape) }
            Self.record("GitHub.API.Project.Addition.Coder.shape", expected: 4) { Benchmark.consume(GitHub.API.Project.Addition.Coder().shape) }
            Self.record("GitHub.API.Project.Item.Coder.shape", expected: 8) { Benchmark.consume(GitHub.API.Project.Item.Coder().shape) }
            Self.record("GitHub.API.Repository.Change.Coder.shape", expected: 6) { Benchmark.consume(GitHub.API.Repository.Change.Coder().shape) }
            Self.record("GitHub.API.Repository.Collaborator.Grant.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Repository.Collaborator.Grant.Coder().shape) }
            Self.record("GitHub.API.Repository.License.Coder.shape", expected: 3) { Benchmark.consume(GitHub.API.Repository.License.Coder().shape) }
            Self.record("GitHub.API.Repository.Metadata.Coder.shape", expected: 19) { Benchmark.consume(GitHub.API.Repository.Metadata.Coder().shape) }
            Self.record("GitHub.API.Repository.Reporting.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Repository.Reporting.Coder().shape) }
            Self.record("GitHub.API.Repository.Security.Coder.shape", expected: 4) { Benchmark.consume(GitHub.API.Repository.Security.Coder().shape) }
            Self.record("GitHub.API.Repository.Stargazer.Coder.shape", expected: 4) { Benchmark.consume(GitHub.API.Repository.Stargazer.Coder().shape) }
            Self.record("GitHub.API.Repository.Summary.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Repository.Summary.Coder().shape) }
            Self.record("GitHub.API.Ruleset.Bypass.Coder.shape", expected: 3) { Benchmark.consume(GitHub.API.Ruleset.Bypass.Coder().shape) }
            Self.record("GitHub.API.Ruleset.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Ruleset.Coder().shape) }
            Self.record("GitHub.API.Ruleset.Detail.Coder.shape", expected: 12) { Benchmark.consume(GitHub.API.Ruleset.Detail.Coder().shape) }
            Self.record("GitHub.API.Ruleset.Draft.Coder.shape", expected: 20) { Benchmark.consume(GitHub.API.Ruleset.Draft.Coder().shape) }
            Self.record("GitHub.API.Ruleset.Rule.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Ruleset.Rule.Coder().shape) }
            Self.record("GitHub.API.Traffic.Clones.Coder.shape", expected: 5) { Benchmark.consume(GitHub.API.Traffic.Clones.Coder().shape) }
            Self.record("GitHub.API.Traffic.Path.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Traffic.Path.Coder().shape) }
            Self.record("GitHub.API.Traffic.Referrer.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Traffic.Referrer.Coder().shape) }
            Self.record("GitHub.API.Traffic.Sample.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Traffic.Sample.Coder().shape) }
            Self.record("GitHub.API.Traffic.Views.Coder.shape", expected: 5) { Benchmark.consume(GitHub.API.Traffic.Views.Coder().shape) }
            Self.record("GitHub.API.User.Account.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.User.Account.Coder().shape) }
            Self.record("GitHub.API.User.Email.Coder.shape", expected: 3) { Benchmark.consume(GitHub.API.User.Email.Coder().shape) }
            Self.record("GitHub.API.User.Profile.Coder.shape", expected: 8) { Benchmark.consume(GitHub.API.User.Profile.Coder().shape) }
            Self.record("GitHub.API.User.Summary.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.User.Summary.Coder().shape) }
            Self.record("GitHub.API.Workflow.Run.Job.Coder.shape", expected: 8) { Benchmark.consume(GitHub.API.Workflow.Run.Job.Coder().shape) }
            Self.record("GitHub.API.Workflow.Run.Summary.Coder.shape", expected: 11) { Benchmark.consume(GitHub.API.Workflow.Run.Summary.Coder().shape) }
            Self.record("GitHub.API.Workflow.Summary.Coder.shape", expected: 2) { Benchmark.consume(GitHub.API.Workflow.Summary.Coder().shape) }
            Self.record("GitHub.API.Workflow.Trigger.Coder.shape", expected: 4) { Benchmark.consume(GitHub.API.Workflow.Trigger.Coder().shape) }
        }

        @Test
        func `GitHub JSON values with no hand count yet`() {
            let path: IETF.RFC.`3986`.URI.Path = []
            let value0 = GitHub.API.Language(name: "a")
            Self.record("GitHub.API.Language.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(value0, by: GitHub.API.Language.coder)) }
            let value1 = GitHub.API.Repository.Change(security: .init(isScanning: true))
            Self.record("GitHub.API.Repository.Change.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(value1, by: GitHub.API.Repository.Change.coder)) }
            let value2 = GitHub.API.Repository.Collaborator.Grant(permission: .pull)
            Self.record("GitHub.API.Repository.Collaborator.Grant.Coder.serialize(_:into:)", expected: 1) {
                Benchmark.consume(Self.written(value2, by: GitHub.API.Repository.Collaborator.Grant.coder))
            }
            let value3 = GitHub.API.Repository.License(key: "a", name: "a", spdx: "a", url: nil, node: "a")
            Self.record("GitHub.API.Repository.License.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(value3, by: GitHub.API.Repository.License.coder)) }
            let value4 = GitHub.API.Repository.Reporting(isEnabled: true)
            Self.record("GitHub.API.Repository.Reporting.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(value4, by: GitHub.API.Repository.Reporting.coder)) }
            let value5 = GitHub.API.Repository.Security(isScanning: true)
            Self.record("GitHub.API.Repository.Security.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(value5, by: GitHub.API.Repository.Security.coder)) }
            let value6 = GitHub.API.Ruleset(id: 1, name: "a", target: "a", enforcement: "a")
            Self.record("GitHub.API.Ruleset.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(value6, by: GitHub.API.Ruleset.coder)) }
            let value10 = GitHub.API.Ruleset.Detail(id: 1, target: "a", enforcement: "a", include: [], rules: [], bypass: nil)
            Self.record("GitHub.API.Ruleset.Detail.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(value10, by: GitHub.API.Ruleset.Detail.coder)) }
            let value7 = GitHub.API.Ruleset.Draft(name: "a", target: "a", refs: [], rules: [])
            Self.record("GitHub.API.Ruleset.Draft.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(value7, by: GitHub.API.Ruleset.Draft.coder)) }
            let value8 = GitHub.API.Ruleset.Rule(type: "a", ruleset: 1)
            Self.record("GitHub.API.Ruleset.Rule.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(value8, by: GitHub.API.Ruleset.Rule.coder)) }
            let value9 = GitHub.API.Traffic.Path(path: path, title: "a", count: 1, uniques: 1)
            Self.record("GitHub.API.Traffic.Path.Coder.serialize(_:into:)", expected: 1) { Benchmark.consume(Self.written(value9, by: GitHub.API.Traffic.Path.coder)) }
        }

        @Test
        func `GitHub values that hold what they are built from`() {
            Self.record("GitHub.API.Repository.Slug.coder", expected: 1) { Benchmark.consume(GitHub.API.Repository.Slug.coder) }
            let redirect = IETF.RFC.`3986`.URI(unchecked: "https://example.com/callback")
            let authorization = GitHub.API.OAuth.Authorization(client: "a", redirect: redirect, scopes: ["repo", "read:org"], state: "a")
            Self.record("GitHub.API.OAuth.Authorization.address", expected: 10) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try authorization.address)
                } catch {}
            }
            Self.record("GitHub.API.Workflow.Run.Job.Log.Failure.init(log:)", expected: 5) {
                Benchmark.consume(GitHub.API.Workflow.Run.Job.Log.Failure(log: "Compiling\na.swift:1: error: cannot find x in scope\n"))
            }
        }
    }
#endif
