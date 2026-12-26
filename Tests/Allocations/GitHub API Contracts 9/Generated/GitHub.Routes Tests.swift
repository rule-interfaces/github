#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Contracts_9
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts9.Applications.Grant.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts9.Applications.Grant.Delete.route) }
            Self.record("GitHubContracts9.Applications.Token.Scoped.Create.route", expected: 3) { Benchmark.consume(GitHubContracts9.Applications.Token.Scoped.Create.route) }
            Self.record("GitHubContracts9.Applications.Token.Create.route", expected: 3) { Benchmark.consume(GitHubContracts9.Applications.Token.Create.route) }
            Self.record("GitHubContracts9.Applications.Token.Update.route", expected: 3) { Benchmark.consume(GitHubContracts9.Applications.Token.Update.route) }
            Self.record("GitHubContracts9.Applications.Token.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts9.Applications.Token.Delete.route) }
            Self.record("GitHubContracts9.Apps.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.Apps.Get.route) }
            Self.record("GitHubContracts9.Assignments.AcceptedAssignments.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Assignments.AcceptedAssignments.Get.route) }
            Self.record("GitHubContracts9.Assignments.Grades.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Assignments.Grades.Get.route) }
            Self.record("GitHubContracts9.Assignments.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.Assignments.Get.route) }
            Self.record("GitHubContracts9.Classrooms.Assignments.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Classrooms.Assignments.Get.route) }
            Self.record("GitHubContracts9.Classrooms.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.Classrooms.Get.route) }
            Self.record("GitHubContracts9.Classrooms.GetClassroomId.route", expected: 2) { Benchmark.consume(GitHubContracts9.Classrooms.GetClassroomId.route) }
            Self.record("GitHubContracts9.CodesOfConduct.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.CodesOfConduct.List.route) }
            Self.record("GitHubContracts9.CodesOfConduct.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.CodesOfConduct.Get.route) }
            Self.record("GitHubContracts9.Credentials.Revoke.Create.route", expected: 2) { Benchmark.consume(GitHubContracts9.Credentials.Revoke.Create.route) }
            Self.record("GitHubContracts9.Emojis.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.Emojis.Get.route) }
            Self.record("GitHubContracts9.Enterprises.Actions.Cache.RetentionLimit.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Enterprises.Actions.Cache.RetentionLimit.Get.route) }
            Self.record("GitHubContracts9.Enterprises.Actions.Cache.RetentionLimit.Replace.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.Actions.Cache.RetentionLimit.Replace.route)
            }
            Self.record("GitHubContracts9.Enterprises.Actions.Cache.StorageLimit.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Enterprises.Actions.Cache.StorageLimit.Get.route) }
            Self.record("GitHubContracts9.Enterprises.Actions.Cache.StorageLimit.Replace.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.Actions.Cache.StorageLimit.Replace.route)
            }
            Self.record("GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.List.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.List.route)
            }
            Self.record("GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.Create.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.Create.route)
            }
            Self.record("GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.Delete.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.Actions.Oidc.Customization.Properties.Repo.Delete.route)
            }
            Self.record("GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.List.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.List.route)
            }
            Self.record("GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Defaults.Replace.route)
            }
            Self.record("GitHubContracts9.Enterprises.CodeSecurity.Configurations.Repositories.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Repositories.List.route)
            }
            Self.record("GitHubContracts9.Enterprises.CodeSecurity.Configurations.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.Enterprises.CodeSecurity.Configurations.List.route) }
            Self.record("GitHubContracts9.Enterprises.CodeSecurity.Configurations.Create.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Create.route)
            }
            Self.record("GitHubContracts9.Enterprises.CodeSecurity.Configurations.Get.route", expected: 4) { Benchmark.consume(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Get.route) }
            Self.record("GitHubContracts9.Enterprises.CodeSecurity.Configurations.Update.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Update.route)
            }
            Self.record("GitHubContracts9.Enterprises.CodeSecurity.Configurations.Delete.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Delete.route)
            }
            Self.record("GitHubContracts9.Enterprises.CodeSecurity.Configurations.Attach.route", expected: 4) {
                Benchmark.consume(GitHubContracts9.Enterprises.CodeSecurity.Configurations.Attach.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Metrics.Reports.EnterpriseOneDay.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Metrics.Reports.EnterpriseOneDay.Get.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Enterprise28Day.Latest.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Enterprise28Day.Latest.Get.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Metrics.Reports.ReposOneDay.Get.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Metrics.Reports.ReposOneDay.Get.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Metrics.Reports.UserTeamsOneDay.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Metrics.Reports.UserTeamsOneDay.Get.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Metrics.Reports.UsersOneDay.Get.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Metrics.Reports.UsersOneDay.Get.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Users28Day.Latest.Get.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Metrics.Reports.Users28Day.Latest.Get.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Get.route) }
            Self.record("GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Replace.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Policies.CodeReview.Replace.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Policies.CodingAgent.Organizations.Create.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Policies.CodingAgent.Organizations.Create.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Policies.CodingAgent.Organizations.Delete.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Policies.CodingAgent.Organizations.Delete.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Policies.CodingAgent.Replace.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Policies.CodingAgent.Replace.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Create.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Organizations.Delete.route)
            }
            Self.record("GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts9.Enterprises.Copilot.Policies.CopilotInTheCloud.Replace.route)
            }
            Self.record("GitHubContracts9.Enterprises.Dependabot.Alerts.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.Enterprises.Dependabot.Alerts.List.route) }
            Self.record("GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.DefaultLevel.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.DefaultLevel.Replace.route)
            }
            Self.record("GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Get.route", expected: 4) { Benchmark.consume(GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Get.route) }
            Self.record("GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Update.route", expected: 4) {
                Benchmark.consume(GitHubContracts9.Enterprises.Dependabot.RepositoryAccess.Update.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GitHubContracts9.Events.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Events.List.route) }
            Self.record("GitHubContracts9.Feeds.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.Feeds.Get.route) }
            Self.record("GitHubContracts9.Gists.Public.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Gists.Public.List.route) }
            Self.record("GitHubContracts9.Gists.Starred.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Gists.Starred.List.route) }
            Self.record("GitHubContracts9.Gists.Comments.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.Comments.List.route) }
            Self.record("GitHubContracts9.Gists.Comments.Create.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.Comments.Create.route) }
            Self.record("GitHubContracts9.Gists.Comments.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.Comments.Get.route) }
            Self.record("GitHubContracts9.Gists.Comments.Update.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.Comments.Update.route) }
            Self.record("GitHubContracts9.Gists.Comments.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.Comments.Delete.route) }
            Self.record("GitHubContracts9.Gists.Commits.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.Commits.List.route) }
            Self.record("GitHubContracts9.Gists.Forks.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.Forks.List.route) }
            Self.record("GitHubContracts9.Gists.Forks.Create.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.Forks.Create.route) }
            Self.record("GitHubContracts9.Gists.Star.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.Star.Get.route) }
            Self.record("GitHubContracts9.Gists.Star.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.Star.Replace.route) }
            Self.record("GitHubContracts9.Gists.Star.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.Star.Delete.route) }
            Self.record("GitHubContracts9.Gists.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Gists.List.route) }
            Self.record("GitHubContracts9.Gists.Create.route", expected: 2) { Benchmark.consume(GitHubContracts9.Gists.Create.route) }
            Self.record("GitHubContracts9.Gists.GetGistId.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.GetGistId.route) }
            Self.record("GitHubContracts9.Gists.Update.route", expected: 2) { Benchmark.consume(GitHubContracts9.Gists.Update.route) }
            Self.record("GitHubContracts9.Gists.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts9.Gists.Delete.route) }
            Self.record("GitHubContracts9.Gists.GetGistIdSha.route", expected: 3) { Benchmark.consume(GitHubContracts9.Gists.GetGistIdSha.route) }
            Self.record("GitHubContracts9.Gitignore.Templates.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Gitignore.Templates.List.route) }
            Self.record("GitHubContracts9.Gitignore.Templates.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.Gitignore.Templates.Get.route) }
            Self.record("GitHubContracts9.Installation.Repositories.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Installation.Repositories.List.route) }
            Self.record("GitHubContracts9.Installation.Token.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts9.Installation.Token.Delete.route) }
            Self.record("GitHubContracts9.Issues.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Issues.List.route) }
            Self.record("GitHubContracts9.Licenses.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Licenses.List.route) }
            Self.record("GitHubContracts9.Licenses.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.Licenses.Get.route) }
            Self.record("GitHubContracts9.Markdown.Raw.Create.route", expected: 2) { Benchmark.consume(GitHubContracts9.Markdown.Raw.Create.route) }
            Self.record("GitHubContracts9.Markdown.Create.route", expected: 2) { Benchmark.consume(GitHubContracts9.Markdown.Create.route) }
            Self.record("GitHubContracts9.MarketplaceListing.Accounts.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.MarketplaceListing.Accounts.Get.route) }
            Self.record("GitHubContracts9.MarketplaceListing.Plans.Accounts.List.route", expected: 4) { Benchmark.consume(GitHubContracts9.MarketplaceListing.Plans.Accounts.List.route) }
            Self.record("GitHubContracts9.MarketplaceListing.Plans.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.MarketplaceListing.Plans.List.route) }
            Self.record("GitHubContracts9.MarketplaceListing.Stubbed.Accounts.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.MarketplaceListing.Stubbed.Accounts.Get.route) }
            Self.record("GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts9.MarketplaceListing.Stubbed.Plans.Accounts.List.route)
            }
            Self.record("GitHubContracts9.MarketplaceListing.Stubbed.Plans.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.MarketplaceListing.Stubbed.Plans.List.route) }
            Self.record("GitHubContracts9.Meta.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.Meta.Get.route) }
            Self.record("GitHubContracts9.Networks.Events.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.Networks.Events.List.route) }
            Self.record("GitHubContracts9.Notifications.Threads.Subscription.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Notifications.Threads.Subscription.Get.route) }
            Self.record("GitHubContracts9.Notifications.Threads.Subscription.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts9.Notifications.Threads.Subscription.Replace.route) }
            Self.record("GitHubContracts9.Notifications.Threads.Subscription.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts9.Notifications.Threads.Subscription.Delete.route) }
            Self.record("GitHubContracts9.Notifications.Threads.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.Notifications.Threads.Get.route) }
            Self.record("GitHubContracts9.Notifications.Threads.Update.route", expected: 2) { Benchmark.consume(GitHubContracts9.Notifications.Threads.Update.route) }
            Self.record("GitHubContracts9.Notifications.Threads.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts9.Notifications.Threads.Delete.route) }
            Self.record("GitHubContracts9.Notifications.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Notifications.List.route) }
            Self.record("GitHubContracts9.Notifications.Replace.route", expected: 2) { Benchmark.consume(GitHubContracts9.Notifications.Replace.route) }
            Self.record("GitHubContracts9.Octocat.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.Octocat.Get.route) }
            Self.record("GitHubContracts9.Organizations.Actions.Cache.RetentionLimit.Get.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Organizations.Actions.Cache.RetentionLimit.Get.route)
            }
            Self.record("GitHubContracts9.Organizations.Actions.Cache.RetentionLimit.Replace.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Organizations.Actions.Cache.RetentionLimit.Replace.route)
            }
            Self.record("GitHubContracts9.Organizations.Actions.Cache.StorageLimit.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Organizations.Actions.Cache.StorageLimit.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GitHubContracts9.Organizations.Actions.Cache.StorageLimit.Replace.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Organizations.Actions.Cache.StorageLimit.Replace.route)
            }
            Self.record("GitHubContracts9.Organizations.Settings.Billing.AiCredit.Usage.Get.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Organizations.Settings.Billing.AiCredit.Usage.Get.route)
            }
            Self.record("GitHubContracts9.Organizations.Settings.Billing.Budgets.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.Organizations.Settings.Billing.Budgets.List.route) }
            Self.record("GitHubContracts9.Organizations.Settings.Billing.Budgets.Create.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Organizations.Settings.Billing.Budgets.Create.route)
            }
            Self.record("GitHubContracts9.Organizations.Settings.Billing.Budgets.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Organizations.Settings.Billing.Budgets.Get.route) }
            Self.record("GitHubContracts9.Organizations.Settings.Billing.Budgets.Update.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Organizations.Settings.Billing.Budgets.Update.route)
            }
            Self.record("GitHubContracts9.Organizations.Settings.Billing.Budgets.Delete.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Organizations.Settings.Billing.Budgets.Delete.route)
            }
            Self.record("GitHubContracts9.Organizations.Settings.Billing.PremiumRequest.Usage.Get.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Organizations.Settings.Billing.PremiumRequest.Usage.Get.route)
            }
            Self.record("GitHubContracts9.Organizations.Settings.Billing.Usage.Summary.Get.route", expected: 3) {
                Benchmark.consume(GitHubContracts9.Organizations.Settings.Billing.Usage.Summary.Get.route)
            }
            Self.record("GitHubContracts9.Organizations.Settings.Billing.Usage.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Organizations.Settings.Billing.Usage.Get.route) }
            Self.record("GitHubContracts9.Organizations.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Organizations.List.route) }
            Self.record("GitHubContracts9.RateLimit.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.RateLimit.Get.route) }
            Self.record("GitHubContracts9.Repositories.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Repositories.List.route) }
            Self.record("GitHubContracts9.Repositories.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.Repositories.Get.route) }
            Self.record("GitHubContracts9.Search.Code.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Search.Code.List.route) }
            Self.record("GitHubContracts9.Search.Commits.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Search.Commits.List.route) }
            Self.record("GitHubContracts9.Search.Issues.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Search.Issues.List.route) }
            Self.record("GitHubContracts9.Search.Labels.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Search.Labels.List.route) }
            Self.record("GitHubContracts9.Search.Repositories.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Search.Repositories.List.route) }
            Self.record("GitHubContracts9.Search.Topics.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Search.Topics.List.route) }
            Self.record("GitHubContracts9.Search.Users.List.route", expected: 2) { Benchmark.consume(GitHubContracts9.Search.Users.List.route) }
            Self.record("GitHubContracts9.Teams.Invitations.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Invitations.List.route) }
            Self.record("GitHubContracts9.Teams.Members.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Members.List.route) }
            Self.record("GitHubContracts9.Teams.Members.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Members.Get.route) }
            Self.record("GitHubContracts9.Teams.Members.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Members.Replace.route) }
            Self.record("GitHubContracts9.Teams.Members.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Members.Delete.route) }
            Self.record("GitHubContracts9.Teams.Memberships.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Memberships.Get.route) }
            Self.record("GitHubContracts9.Teams.Memberships.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Memberships.Replace.route) }
            Self.record("GitHubContracts9.Teams.Memberships.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Memberships.Delete.route) }
            Self.record("GitHubContracts9.Teams.Repos.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Repos.List.route) }
            Self.record("GitHubContracts9.Teams.Repos.Get.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Repos.Get.route) }
            Self.record("GitHubContracts9.Teams.Repos.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Repos.Replace.route) }
            Self.record("GitHubContracts9.Teams.Repos.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Repos.Delete.route) }
            Self.record("GitHubContracts9.Teams.Teams.List.route", expected: 3) { Benchmark.consume(GitHubContracts9.Teams.Teams.List.route) }
            Self.record("GitHubContracts9.Teams.Get.route", expected: 2) { Benchmark.consume(GitHubContracts9.Teams.Get.route) }
            Self.record("GitHubContracts9.Teams.Update.route", expected: 2) { Benchmark.consume(GitHubContracts9.Teams.Update.route) }
            Self.record("GitHubContracts9.Teams.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts9.Teams.Delete.route) }
        }
    }
#endif
