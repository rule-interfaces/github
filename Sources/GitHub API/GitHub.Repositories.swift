public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Repositories: Repositories.Interface, Sendable {
        public protocol Interface {
            func metadata(_ repository: GitHub.Repository.Slug) async throws(GitHub.Failure) -> GitHub.Repository.Metadata

            func identified(_ id: GitHub.Repository.ID) async throws(GitHub.Failure) -> GitHub.Repository.Metadata

            func content(
                _ repository: GitHub.Repository.Slug,
                path: GitHub.Repository.Path
            ) async throws(GitHub.Failure) -> GitHub.Repository.Entry

            func stargazers(
                _ page: GitHub.Repository.Stargazers
            ) async throws(GitHub.Failure) -> GitHub.List<GitHub.Repository.Stargazers, GitHub.Repository.Stargazer>

            func views(
                _ repository: GitHub.Repository.Slug,
                per interval: GitHub.Traffic.Interval?
            ) async throws(GitHub.Failure) -> GitHub.Traffic.Views

            func clones(
                _ repository: GitHub.Repository.Slug,
                per interval: GitHub.Traffic.Interval?
            ) async throws(GitHub.Failure) -> GitHub.Traffic.Clones

            func paths(_ repository: GitHub.Repository.Slug) async throws(GitHub.Failure) -> GitHub.Items<GitHub.Traffic.Path>

            func referrers(_ repository: GitHub.Repository.Slug) async throws(GitHub.Failure) -> GitHub.Items<GitHub.Traffic.Referrer>

            func commit(_ repository: GitHub.Repository.Slug, reference: GitHub.Commit.Reference) async throws(GitHub.Failure) -> GitHub.Commit

            func commits(
                _ page: GitHub.Commit.Page
            ) async throws(GitHub.Failure) -> GitHub.List<GitHub.Commit.Page, GitHub.Commit>

            func range(
                _ range: GitHub.Commit.Range
            ) async throws(GitHub.Failure) -> GitHub.List<GitHub.Commit.Range, GitHub.Commit>

            func authors(_ commits: GitHub.Commit.Authors) async throws(GitHub.Failure) -> GitHub.Commit.Authors.Answer

            func rules(_ repository: GitHub.Repository.Slug, branch: GitHub.Branch.Name) async throws(GitHub.Failure) -> GitHub.Items<GitHub.Ruleset.Rule>

            func rulesets(_ repository: GitHub.Repository.Slug, parents: Bool) async throws(GitHub.Failure) -> GitHub.Items<GitHub.Ruleset>

            func ruleset(_ repository: GitHub.Repository.Slug, id: UInt64) async throws(GitHub.Failure) -> GitHub.Ruleset.Detail

            func protect(_ repository: GitHub.Repository.Slug, _ ruleset: GitHub.Ruleset.Draft) async throws(GitHub.Failure)

            func replace(_ repository: GitHub.Repository.Slug, ruleset: UInt64, _ draft: GitHub.Ruleset.Draft) async throws(GitHub.Failure)

            func reporting(_ repository: GitHub.Repository.Slug) async throws(GitHub.Failure) -> GitHub.Repository.Reporting

            func report(_ repository: GitHub.Repository.Slug) async throws(GitHub.Failure)

            func configuration(_ repository: GitHub.Repository.Slug) async throws(GitHub.Failure) -> GitHub.Repository.Security.Attachment?

            func update(_ repository: GitHub.Repository.Slug, _ change: GitHub.Repository.Change) async throws(GitHub.Failure)

            func collaborator(_ repository: GitHub.Repository.Slug, login: GitHub.User.Login) async throws(GitHub.Failure) -> Bool

            func invite(
                _ repository: GitHub.Repository.Slug,
                login: GitHub.User.Login,
                _ grant: GitHub.Repository.Collaborator.Grant
            ) async throws(GitHub.Failure) -> GitHub.Repository.Collaborator.Invitation

            func remove(_ repository: GitHub.Repository.Slug, login: GitHub.User.Login) async throws(GitHub.Failure)

            func zipball(
                _ repository: GitHub.Repository.Slug,
                ref: GitHub.Commit.Reference
            ) async throws(GitHub.Failure) -> GitHub.Repository.Zipball.Answer
        }
    }
}

extension GitHub.Repositories: HTTP.Interface {}
