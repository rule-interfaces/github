public import GitHub
public import GitHub_Types_2
public import JSON
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequestReviewRequest: Hashable, Sendable, JSON.Coded {
        public var users: [GitHub.SimpleUser]
        public var teams: [GitHub.Team]

        public init(users: [GitHub.SimpleUser], teams: [GitHub.Team]) {
            self.users = users
            self.teams = teams
        }
    }
}
