public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GitHub {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            func repositories(
                _ page: GitHub.Organization.Repositories
            ) async throws(GitHub.Failure) -> GitHub.List<GitHub.Organization.Repositories, GitHub.Repository.Summary>

            func rulesets(_ organization: GitHub.Organization.Name) async throws(GitHub.Failure) -> GitHub.Items<GitHub.Ruleset>

            func protect(_ organization: GitHub.Organization.Name, _ ruleset: GitHub.Ruleset.Draft) async throws(GitHub.Failure)

            func replace(_ organization: GitHub.Organization.Name, ruleset: UInt64, _ draft: GitHub.Ruleset.Draft) async throws(GitHub.Failure)
        }
    }
}

extension GitHub.Organizations: HTTP.Interface {}
