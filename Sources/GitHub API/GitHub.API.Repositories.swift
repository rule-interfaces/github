public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func metadata(_ repository: GitHub.API.Repository.Slug) async throws(GitHub.API.Failure) -> GitHub.API.Repository.Metadata

            func identified(_ id: GitHub.API.Repository.ID) async throws(GitHub.API.Failure) -> GitHub.API.Repository.Metadata

            func file(
                _ repository: GitHub.API.Repository.Slug,
                path: GitHub.API.Repository.Path
            ) async throws(GitHub.API.Failure) -> GitHub.API.Repository.File

            func content(
                _ repository: GitHub.API.Repository.Slug,
                path: GitHub.API.Repository.Path
            ) async throws(GitHub.API.Failure) -> GitHub.API.Repository.Entry

            func stargazers(
                _ page: GitHub.API.Repository.Stargazers
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.Repository.Stargazers, GitHub.API.Repository.Stargazer>

            func views(
                _ repository: GitHub.API.Repository.Slug,
                per interval: GitHub.API.Traffic.Interval?
            ) async throws(GitHub.API.Failure) -> GitHub.API.Traffic.Views

            func clones(
                _ repository: GitHub.API.Repository.Slug,
                per interval: GitHub.API.Traffic.Interval?
            ) async throws(GitHub.API.Failure) -> GitHub.API.Traffic.Clones

            func paths(_ repository: GitHub.API.Repository.Slug) async throws(GitHub.API.Failure) -> GitHub.API.Items<GitHub.API.Traffic.Path>

            func referrers(_ repository: GitHub.API.Repository.Slug) async throws(GitHub.API.Failure) -> GitHub.API.Items<GitHub.API.Traffic.Referrer>

            func commit(_ repository: GitHub.API.Repository.Slug, reference: GitHub.API.Commit.Reference) async throws(GitHub.API.Failure) -> GitHub.API.Commit

            func commits(
                _ page: GitHub.API.Commit.Page
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.Commit.Page, GitHub.API.Commit>

            func range(
                _ range: GitHub.API.Commit.Range
            ) async throws(GitHub.API.Failure) -> GitHub.API.List<GitHub.API.Commit.Range, GitHub.API.Commit>

            func authors(_ commits: GitHub.API.Commit.Authors) async throws(GitHub.API.Failure) -> GitHub.API.Commit.Authors.Answer

            func rules(_ repository: GitHub.API.Repository.Slug, branch: GitHub.API.Branch.Name) async throws(GitHub.API.Failure) -> GitHub.API.Items<GitHub.API.Ruleset.Rule>

            func rulesets(_ repository: GitHub.API.Repository.Slug, parents: Bool) async throws(GitHub.API.Failure) -> GitHub.API.Items<GitHub.API.Ruleset>

            func ruleset(_ repository: GitHub.API.Repository.Slug, id: UInt64) async throws(GitHub.API.Failure) -> GitHub.API.Ruleset.Detail

            func protect(_ repository: GitHub.API.Repository.Slug, _ ruleset: GitHub.API.Ruleset.Draft) async throws(GitHub.API.Failure)

            func replace(_ repository: GitHub.API.Repository.Slug, ruleset: UInt64, _ draft: GitHub.API.Ruleset.Draft) async throws(GitHub.API.Failure)

            func reporting(_ repository: GitHub.API.Repository.Slug) async throws(GitHub.API.Failure) -> GitHub.API.Repository.Reporting

            func report(_ repository: GitHub.API.Repository.Slug) async throws(GitHub.API.Failure)

            func configuration(_ repository: GitHub.API.Repository.Slug) async throws(GitHub.API.Failure) -> GitHub.API.Repository.Security.Attachment?

            func update(_ repository: GitHub.API.Repository.Slug, _ change: GitHub.API.Repository.Change) async throws(GitHub.API.Failure)

            func fork(_ source: GitHub.API.Repository.Slug, _ fork: GitHub.API.Repository.Fork) async throws(GitHub.API.Failure) -> GitHub.API.Repository.Metadata

            func collaborator(_ repository: GitHub.API.Repository.Slug, login: GitHub.API.User.Login) async throws(GitHub.API.Failure) -> Bool

            func invite(
                _ repository: GitHub.API.Repository.Slug,
                login: GitHub.API.User.Login,
                _ grant: GitHub.API.Repository.Collaborator.Grant
            ) async throws(GitHub.API.Failure) -> GitHub.API.Repository.Collaborator.Invitation

            func remove(_ repository: GitHub.API.Repository.Slug, login: GitHub.API.User.Login) async throws(GitHub.API.Failure)

            func zipball(
                _ repository: GitHub.API.Repository.Slug,
                ref: GitHub.API.Commit.Reference
            ) async throws(GitHub.API.Failure) -> GitHub.API.Repository.Zipball.Answer
        }
    }
}

extension GitHub.API.Repositories: HTTP.Interface {}
