#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts2.Orgs.CodeSecurity.Configurations.Defaults.List.route", expected: 3) {
                Benchmark.consume(GitHubContracts2.Orgs.CodeSecurity.Configurations.Defaults.List.route)
            }
            Self.record("GitHubContracts2.Orgs.CodeSecurity.Configurations.Defaults.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.CodeSecurity.Configurations.Defaults.Replace.route)
            }
            Self.record("GitHubContracts2.Orgs.CodeSecurity.Configurations.Detach.Delete.route", expected: 3) {
                Benchmark.consume(GitHubContracts2.Orgs.CodeSecurity.Configurations.Detach.Delete.route)
            }
            Self.record("GitHubContracts2.Orgs.CodeSecurity.Configurations.Repositories.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.CodeSecurity.Configurations.Repositories.List.route)
            }
            Self.record("GitHubContracts2.Orgs.CodeSecurity.Configurations.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.CodeSecurity.Configurations.List.route) }
            Self.record("GitHubContracts2.Orgs.CodeSecurity.Configurations.Create.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.CodeSecurity.Configurations.Create.route) }
            Self.record("GitHubContracts2.Orgs.CodeSecurity.Configurations.Get.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.CodeSecurity.Configurations.Get.route) }
            Self.record("GitHubContracts2.Orgs.CodeSecurity.Configurations.Update.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.CodeSecurity.Configurations.Update.route) }
            Self.record("GitHubContracts2.Orgs.CodeSecurity.Configurations.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.CodeSecurity.Configurations.Delete.route) }
            Self.record("GitHubContracts2.Orgs.CodeSecurity.Configurations.Attach.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.CodeSecurity.Configurations.Attach.route) }
            Self.record("GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Create.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Create.route) }
            Self.record("GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Codespaces.Access.SelectedUsers.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Codespaces.Access.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Codespaces.Access.Replace.route) }
            Self.record("GitHubContracts2.Orgs.Codespaces.Secrets.PublicKey.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Codespaces.Secrets.PublicKey.Get.route) }
            Self.record("GitHubContracts2.Orgs.Codespaces.Secrets.Repositories.List.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Codespaces.Secrets.Repositories.List.route) }
            Self.record("GitHubContracts2.Orgs.Codespaces.Secrets.Repositories.ReplaceOrgSecretNameRequest.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.Codespaces.Secrets.Repositories.ReplaceOrgSecretNameRequest.route)
            }
            Self.record("GitHubContracts2.Orgs.Codespaces.Secrets.Repositories.ReplaceOrgSecretNameRepositoryId.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.Codespaces.Secrets.Repositories.ReplaceOrgSecretNameRepositoryId.route)
            }
            Self.record("GitHubContracts2.Orgs.Codespaces.Secrets.Repositories.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Codespaces.Secrets.Repositories.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Codespaces.Secrets.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Codespaces.Secrets.List.route) }
            Self.record("GitHubContracts2.Orgs.Codespaces.Secrets.Get.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Codespaces.Secrets.Get.route) }
            Self.record("GitHubContracts2.Orgs.Codespaces.Secrets.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Codespaces.Secrets.Replace.route) }
            Self.record("GitHubContracts2.Orgs.Codespaces.Secrets.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Codespaces.Secrets.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Codespaces.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Codespaces.List.route) }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Get.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Get.route) }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Create.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Create.route) }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Replace.route) }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.Collaborators.Delete.route) }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.Resources.GetOrgSpaceNumber.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.Resources.GetOrgSpaceNumber.route)
            }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.Resources.Create.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.Resources.Create.route) }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.Resources.GetOrgSpaceNumberSpaceResourceId.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.Resources.GetOrgSpaceNumberSpaceResourceId.route)
            }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.Resources.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.Resources.Replace.route) }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.Resources.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.Resources.Delete.route) }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.GetOrgQuery.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.GetOrgQuery.route) }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.Create.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.Create.route) }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.GetOrgSpaceNumber.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.GetOrgSpaceNumber.route) }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.Replace.route) }
            Self.record("GitHubContracts2.Orgs.CopilotSpaces.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.CopilotSpaces.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.Billing.Seats.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.Billing.Seats.Get.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.Billing.SelectedTeams.Create.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.Billing.SelectedTeams.Create.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.Billing.SelectedTeams.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.Billing.SelectedTeams.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Create.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Create.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.Billing.SelectedUsers.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.Billing.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.Billing.Get.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Get.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.CodeReview.Runner.Replace.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.CodeReview.Settings.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.CodeReview.Settings.Get.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.CodeReview.Settings.Update.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.CodeReview.Settings.Update.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.List.route", expected: 3) {
                Benchmark.consume(GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.List.route)
            }
            Self.record("GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.ReplaceOrgRequest.route", expected: 3) {
                Benchmark.consume(GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.ReplaceOrgRequest.route)
            }
            Self.record("GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.ReplaceOrgRepositoryId.route", expected: 3) {
                Benchmark.consume(GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.ReplaceOrgRepositoryId.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Delete.route", expected: 3) {
                Benchmark.consume(GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Repositories.Delete.route)
            }
            Self.record("GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Get.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.CodingAgent.Permissions.Replace.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.ContentExclusion.Get.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.ContentExclusion.Get.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.ContentExclusion.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.ContentExclusion.Replace.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.Metrics.Reports.OrganizationOneDay.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.Copilot.Metrics.Reports.OrganizationOneDay.Get.route)
            }
            Self.record("GitHubContracts2.Orgs.Copilot.Metrics.Reports.Organization28Day.Latest.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.Copilot.Metrics.Reports.Organization28Day.Latest.Get.route)
            }
            Self.record("GitHubContracts2.Orgs.Copilot.Metrics.Reports.ReposOneDay.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.Metrics.Reports.ReposOneDay.Get.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.Metrics.Reports.UserTeamsOneDay.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.Copilot.Metrics.Reports.UserTeamsOneDay.Get.route)
            }
            Self.record("GitHubContracts2.Orgs.Copilot.Metrics.Reports.UsersOneDay.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.Metrics.Reports.UsersOneDay.Get.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.Metrics.Reports.Users28Day.Latest.Get.route", expected: 3) {
                Benchmark.consume(GitHubContracts2.Orgs.Copilot.Metrics.Reports.Users28Day.Latest.Get.route)
            }
            Self.record("GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Get.route) }
            Self.record("GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Copilot.Policies.CodeReview.Replace.route) }
            Self.record("GitHubContracts2.Orgs.Dependabot.Alerts.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Dependabot.Alerts.List.route) }
            Self.record("GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.Dependabot.RepositoryAccess.DefaultLevel.Replace.route)
            }
            Self.record("GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Get.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Get.route) }
            Self.record("GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Update.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Dependabot.RepositoryAccess.Update.route) }
            Self.record("GitHubContracts2.Orgs.Dependabot.Secrets.PublicKey.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Dependabot.Secrets.PublicKey.Get.route) }
            Self.record("GitHubContracts2.Orgs.Dependabot.Secrets.Repositories.List.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Dependabot.Secrets.Repositories.List.route) }
            Self.record("GitHubContracts2.Orgs.Dependabot.Secrets.Repositories.ReplaceOrgSecretNameRequest.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.Dependabot.Secrets.Repositories.ReplaceOrgSecretNameRequest.route)
            }
            Self.record("GitHubContracts2.Orgs.Dependabot.Secrets.Repositories.ReplaceOrgSecretNameRepositoryId.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.Dependabot.Secrets.Repositories.ReplaceOrgSecretNameRepositoryId.route)
            }
            Self.record("GitHubContracts2.Orgs.Dependabot.Secrets.Repositories.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Dependabot.Secrets.Repositories.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Dependabot.Secrets.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Dependabot.Secrets.List.route) }
            Self.record("GitHubContracts2.Orgs.Dependabot.Secrets.Get.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Dependabot.Secrets.Get.route) }
            Self.record("GitHubContracts2.Orgs.Dependabot.Secrets.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Dependabot.Secrets.Replace.route) }
            Self.record("GitHubContracts2.Orgs.Dependabot.Secrets.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Dependabot.Secrets.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Docker.Conflicts.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Docker.Conflicts.List.route) }
            Self.record("GitHubContracts2.Orgs.Events.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Events.List.route) }
            Self.record("GitHubContracts2.Orgs.FailedInvitations.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.FailedInvitations.List.route) }
            Self.record("GitHubContracts2.Orgs.Hooks.Config.Get.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Hooks.Config.Get.route) }
            Self.record("GitHubContracts2.Orgs.Hooks.Config.Update.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Hooks.Config.Update.route) }
            Self.record("GitHubContracts2.Orgs.Hooks.Deliveries.List.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Hooks.Deliveries.List.route) }
            Self.record("GitHubContracts2.Orgs.Hooks.Deliveries.Get.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Hooks.Deliveries.Get.route) }
            Self.record("GitHubContracts2.Orgs.Hooks.Deliveries.Attempts.route", expected: 5) { Benchmark.consume(GitHubContracts2.Orgs.Hooks.Deliveries.Attempts.route) }
            Self.record("GitHubContracts2.Orgs.Hooks.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Hooks.List.route) }
            Self.record("GitHubContracts2.Orgs.Hooks.Create.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Hooks.Create.route) }
            Self.record("GitHubContracts2.Orgs.Hooks.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Hooks.Get.route) }
            Self.record("GitHubContracts2.Orgs.Hooks.Update.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Hooks.Update.route) }
            Self.record("GitHubContracts2.Orgs.Hooks.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Hooks.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Hooks.Pings.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Hooks.Pings.route) }
            Self.record("GitHubContracts2.Orgs.Insights.Api.RouteStats.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Insights.Api.RouteStats.List.route) }
            Self.record("GitHubContracts2.Orgs.Insights.Api.SubjectStats.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Insights.Api.SubjectStats.List.route) }
            Self.record("GitHubContracts2.Orgs.Insights.Api.SummaryStats.Users.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Insights.Api.SummaryStats.Users.Get.route) }
            Self.record("GitHubContracts2.Orgs.Insights.Api.SummaryStats.GetOrgQuery.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Insights.Api.SummaryStats.GetOrgQuery.route) }
            Self.record("GitHubContracts2.Orgs.Insights.Api.SummaryStats.GetOrgActorType.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.Insights.Api.SummaryStats.GetOrgActorType.route)
            }
            Self.record("GitHubContracts2.Orgs.Insights.Api.TimeStats.Users.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Insights.Api.TimeStats.Users.List.route) }
            Self.record("GitHubContracts2.Orgs.Insights.Api.TimeStats.ListOrgQuery.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Insights.Api.TimeStats.ListOrgQuery.route) }
            Self.record("GitHubContracts2.Orgs.Insights.Api.TimeStats.ListOrgActorType.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Insights.Api.TimeStats.ListOrgActorType.route) }
            Self.record("GitHubContracts2.Orgs.Insights.Api.UserStats.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Insights.Api.UserStats.List.route) }
            Self.record("GitHubContracts2.Orgs.Installation.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Installation.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GitHubContracts2.Orgs.Installations.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Installations.List.route) }
            Self.record("GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Get.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Get.route) }
            Self.record("GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Update.route", expected: 4) {
                Benchmark.consume(GitHubContracts2.Orgs.InteractionLimits.Pulls.CreationCap.Update.route)
            }
            Self.record("GitHubContracts2.Orgs.InteractionLimits.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.InteractionLimits.Get.route) }
            Self.record("GitHubContracts2.Orgs.InteractionLimits.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.InteractionLimits.Replace.route) }
            Self.record("GitHubContracts2.Orgs.InteractionLimits.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.InteractionLimits.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Invitations.Teams.List.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Invitations.Teams.List.route) }
            Self.record("GitHubContracts2.Orgs.Invitations.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Invitations.List.route) }
            Self.record("GitHubContracts2.Orgs.Invitations.Create.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Invitations.Create.route) }
            Self.record("GitHubContracts2.Orgs.Invitations.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Invitations.Delete.route) }
            Self.record("GitHubContracts2.Orgs.IssueFields.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.IssueFields.List.route) }
            Self.record("GitHubContracts2.Orgs.IssueFields.Create.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.IssueFields.Create.route) }
            Self.record("GitHubContracts2.Orgs.IssueFields.Update.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.IssueFields.Update.route) }
            Self.record("GitHubContracts2.Orgs.IssueFields.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.IssueFields.Delete.route) }
            Self.record("GitHubContracts2.Orgs.IssueTypes.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.IssueTypes.List.route) }
            Self.record("GitHubContracts2.Orgs.IssueTypes.Create.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.IssueTypes.Create.route) }
            Self.record("GitHubContracts2.Orgs.IssueTypes.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.IssueTypes.Replace.route) }
            Self.record("GitHubContracts2.Orgs.IssueTypes.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.IssueTypes.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Issues.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Issues.List.route) }
            Self.record("GitHubContracts2.Orgs.Members.Codespaces.List.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Members.Codespaces.List.route) }
            Self.record("GitHubContracts2.Orgs.Members.Codespaces.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Members.Codespaces.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Members.Codespaces.Stop.route", expected: 5) { Benchmark.consume(GitHubContracts2.Orgs.Members.Codespaces.Stop.route) }
            Self.record("GitHubContracts2.Orgs.Members.Copilot.Get.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Members.Copilot.Get.route) }
            Self.record("GitHubContracts2.Orgs.Members.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Members.List.route) }
            Self.record("GitHubContracts2.Orgs.Members.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Members.Get.route) }
            Self.record("GitHubContracts2.Orgs.Members.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Members.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Memberships.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Memberships.Get.route) }
            Self.record("GitHubContracts2.Orgs.Memberships.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Memberships.Replace.route) }
            Self.record("GitHubContracts2.Orgs.Memberships.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Memberships.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Migrations.Archive.Get.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Migrations.Archive.Get.route) }
            Self.record("GitHubContracts2.Orgs.Migrations.Archive.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Migrations.Archive.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Migrations.Repos.Lock.Delete.route", expected: 5) { Benchmark.consume(GitHubContracts2.Orgs.Migrations.Repos.Lock.Delete.route) }
            Self.record("GitHubContracts2.Orgs.Migrations.Repositories.List.route", expected: 4) { Benchmark.consume(GitHubContracts2.Orgs.Migrations.Repositories.List.route) }
            Self.record("GitHubContracts2.Orgs.Migrations.List.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Migrations.List.route) }
            Self.record("GitHubContracts2.Orgs.Migrations.Create.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Migrations.Create.route) }
            Self.record("GitHubContracts2.Orgs.Migrations.Get.route", expected: 3) { Benchmark.consume(GitHubContracts2.Orgs.Migrations.Get.route) }
        }
    }
#endif
