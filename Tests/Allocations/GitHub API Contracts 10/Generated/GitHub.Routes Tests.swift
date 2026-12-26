#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Contracts_10
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts10.User.Blocks.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Blocks.List.route) }
            Self.record("GitHubContracts10.User.Blocks.Get.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Blocks.Get.route) }
            Self.record("GitHubContracts10.User.Blocks.Replace.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Blocks.Replace.route) }
            Self.record("GitHubContracts10.User.Blocks.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Blocks.Delete.route) }
            Self.record("GitHubContracts10.User.Codespaces.Secrets.PublicKey.Get.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Codespaces.Secrets.PublicKey.Get.route) }
            Self.record("GitHubContracts10.User.Codespaces.Secrets.Repositories.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Codespaces.Secrets.Repositories.List.route) }
            Self.record("GitHubContracts10.User.Codespaces.Secrets.Repositories.ReplaceSecretNameRequest.route", expected: 3) {
                Benchmark.consume(GitHubContracts10.User.Codespaces.Secrets.Repositories.ReplaceSecretNameRequest.route)
            }
            Self.record("GitHubContracts10.User.Codespaces.Secrets.Repositories.ReplaceSecretNameRepositoryId.route", expected: 3) {
                Benchmark.consume(GitHubContracts10.User.Codespaces.Secrets.Repositories.ReplaceSecretNameRepositoryId.route)
            }
            Self.record("GitHubContracts10.User.Codespaces.Secrets.Repositories.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Codespaces.Secrets.Repositories.Delete.route) }
            Self.record("GitHubContracts10.User.Codespaces.Secrets.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Codespaces.Secrets.List.route) }
            Self.record("GitHubContracts10.User.Codespaces.Secrets.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Codespaces.Secrets.Get.route) }
            Self.record("GitHubContracts10.User.Codespaces.Secrets.Replace.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Codespaces.Secrets.Replace.route) }
            Self.record("GitHubContracts10.User.Codespaces.Secrets.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Codespaces.Secrets.Delete.route) }
            Self.record("GitHubContracts10.User.Codespaces.Exports.Create.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Codespaces.Exports.Create.route) }
            Self.record("GitHubContracts10.User.Codespaces.Exports.Get.route", expected: 4) { Benchmark.consume(GitHubContracts10.User.Codespaces.Exports.Get.route) }
            Self.record("GitHubContracts10.User.Codespaces.Machines.List.route", expected: 4) { Benchmark.consume(GitHubContracts10.User.Codespaces.Machines.List.route) }
            Self.record("GitHubContracts10.User.Codespaces.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Codespaces.List.route) }
            Self.record("GitHubContracts10.User.Codespaces.Create.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Codespaces.Create.route) }
            Self.record("GitHubContracts10.User.Codespaces.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Codespaces.Get.route) }
            Self.record("GitHubContracts10.User.Codespaces.Update.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Codespaces.Update.route) }
            Self.record("GitHubContracts10.User.Codespaces.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Codespaces.Delete.route) }
            Self.record("GitHubContracts10.User.Codespaces.Publish.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Codespaces.Publish.route) }
            Self.record("GitHubContracts10.User.Codespaces.Start.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Codespaces.Start.route) }
            Self.record("GitHubContracts10.User.Codespaces.Stop.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Codespaces.Stop.route) }
            Self.record("GitHubContracts10.User.Docker.Conflicts.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Docker.Conflicts.List.route) }
            Self.record("GitHubContracts10.User.Email.Visibility.Update.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Email.Visibility.Update.route) }
            Self.record("GitHubContracts10.User.Emails.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Emails.List.route) }
            Self.record("GitHubContracts10.User.Emails.Create.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Emails.Create.route) }
            Self.record("GitHubContracts10.User.Emails.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Emails.Delete.route) }
            Self.record("GitHubContracts10.User.Followers.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Followers.List.route) }
            Self.record("GitHubContracts10.User.Following.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Following.List.route) }
            Self.record("GitHubContracts10.User.Following.Get.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Following.Get.route) }
            Self.record("GitHubContracts10.User.Following.Replace.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Following.Replace.route) }
            Self.record("GitHubContracts10.User.Following.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Following.Delete.route) }
            Self.record("GitHubContracts10.User.GpgKeys.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.GpgKeys.List.route) }
            Self.record("GitHubContracts10.User.GpgKeys.Create.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.GpgKeys.Create.route) }
            Self.record("GitHubContracts10.User.GpgKeys.Get.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.GpgKeys.Get.route) }
            Self.record("GitHubContracts10.User.GpgKeys.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.GpgKeys.Delete.route) }
            Self.record("GitHubContracts10.User.Installations.Repositories.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Installations.Repositories.List.route) }
            Self.record("GitHubContracts10.User.Installations.Repositories.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Installations.Repositories.Replace.route) }
            Self.record("GitHubContracts10.User.Installations.Repositories.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Installations.Repositories.Delete.route) }
            Self.record("GitHubContracts10.User.Installations.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Installations.List.route) }
            Self.record("GitHubContracts10.User.InteractionLimits.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.InteractionLimits.Get.route) }
            Self.record("GitHubContracts10.User.InteractionLimits.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.InteractionLimits.Replace.route) }
            Self.record("GitHubContracts10.User.InteractionLimits.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.InteractionLimits.Delete.route) }
            Self.record("GitHubContracts10.User.IssueFields.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.IssueFields.List.route) }
            Self.record("GitHubContracts10.User.IssueFields.Create.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.IssueFields.Create.route) }
            Self.record("GitHubContracts10.User.IssueFields.Update.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.IssueFields.Update.route) }
            Self.record("GitHubContracts10.User.IssueFields.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.IssueFields.Delete.route) }
            Self.record("GitHubContracts10.User.IssueTypes.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.IssueTypes.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("GitHubContracts10.User.IssueTypes.Create.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.IssueTypes.Create.route) }
            Self.record("GitHubContracts10.User.IssueTypes.Replace.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.IssueTypes.Replace.route) }
            Self.record("GitHubContracts10.User.IssueTypes.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.IssueTypes.Delete.route) }
            Self.record("GitHubContracts10.User.Issues.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Issues.List.route) }
            Self.record("GitHubContracts10.User.Keys.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Keys.List.route) }
            Self.record("GitHubContracts10.User.Keys.Create.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Keys.Create.route) }
            Self.record("GitHubContracts10.User.Keys.Get.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Keys.Get.route) }
            Self.record("GitHubContracts10.User.Keys.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Keys.Delete.route) }
            Self.record("GitHubContracts10.User.MarketplacePurchases.Stubbed.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.MarketplacePurchases.Stubbed.List.route) }
            Self.record("GitHubContracts10.User.MarketplacePurchases.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.MarketplacePurchases.List.route) }
            Self.record("GitHubContracts10.User.Memberships.Orgs.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Memberships.Orgs.List.route) }
            Self.record("GitHubContracts10.User.Memberships.Orgs.Get.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Memberships.Orgs.Get.route) }
            Self.record("GitHubContracts10.User.Memberships.Orgs.Update.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Memberships.Orgs.Update.route) }
            Self.record("GitHubContracts10.User.Migrations.Archive.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Migrations.Archive.Get.route) }
            Self.record("GitHubContracts10.User.Migrations.Archive.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Migrations.Archive.Delete.route) }
            Self.record("GitHubContracts10.User.Migrations.Repos.Lock.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts10.User.Migrations.Repos.Lock.Delete.route) }
            Self.record("GitHubContracts10.User.Migrations.Repositories.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Migrations.Repositories.List.route) }
            Self.record("GitHubContracts10.User.Migrations.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Migrations.List.route) }
            Self.record("GitHubContracts10.User.Migrations.Create.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Migrations.Create.route) }
            Self.record("GitHubContracts10.User.Migrations.Get.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Migrations.Get.route) }
            Self.record("GitHubContracts10.User.Orgs.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Orgs.List.route) }
            Self.record("GitHubContracts10.User.Packages.Versions.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Packages.Versions.List.route) }
            Self.record("GitHubContracts10.User.Packages.Versions.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Packages.Versions.Get.route) }
            Self.record("GitHubContracts10.User.Packages.Versions.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Packages.Versions.Delete.route) }
            Self.record("GitHubContracts10.User.Packages.Versions.Restore.route", expected: 4) { Benchmark.consume(GitHubContracts10.User.Packages.Versions.Restore.route) }
            Self.record("GitHubContracts10.User.Packages.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Packages.List.route) }
            Self.record("GitHubContracts10.User.Packages.Get.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Packages.Get.route) }
            Self.record("GitHubContracts10.User.Packages.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Packages.Delete.route) }
            Self.record("GitHubContracts10.User.Packages.Restore.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.Packages.Restore.route) }
            Self.record("GitHubContracts10.User.PublicEmails.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.PublicEmails.List.route) }
            Self.record("GitHubContracts10.User.Repos.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Repos.List.route) }
            Self.record("GitHubContracts10.User.Repos.Create.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Repos.Create.route) }
            Self.record("GitHubContracts10.User.RepositoryInvitations.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.RepositoryInvitations.List.route) }
            Self.record("GitHubContracts10.User.RepositoryInvitations.Update.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.RepositoryInvitations.Update.route) }
            Self.record("GitHubContracts10.User.RepositoryInvitations.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.RepositoryInvitations.Delete.route) }
            Self.record("GitHubContracts10.User.SocialAccounts.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.SocialAccounts.List.route) }
            Self.record("GitHubContracts10.User.SocialAccounts.Create.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.SocialAccounts.Create.route) }
            Self.record("GitHubContracts10.User.SocialAccounts.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.SocialAccounts.Delete.route) }
            Self.record("GitHubContracts10.User.SshSigningKeys.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.SshSigningKeys.List.route) }
            Self.record("GitHubContracts10.User.SshSigningKeys.Create.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.SshSigningKeys.Create.route) }
            Self.record("GitHubContracts10.User.SshSigningKeys.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.SshSigningKeys.Get.route) }
            Self.record("GitHubContracts10.User.SshSigningKeys.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.SshSigningKeys.Delete.route) }
            Self.record("GitHubContracts10.User.Starred.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Starred.List.route) }
            Self.record("GitHubContracts10.User.Starred.Get.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Starred.Get.route) }
            Self.record("GitHubContracts10.User.Starred.Replace.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Starred.Replace.route) }
            Self.record("GitHubContracts10.User.Starred.Delete.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Starred.Delete.route) }
            Self.record("GitHubContracts10.User.Starred.Timed.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Starred.Timed.route) }
            Self.record("GitHubContracts10.User.Subscriptions.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Subscriptions.List.route) }
            Self.record("GitHubContracts10.User.Teams.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Teams.List.route) }
            Self.record("GitHubContracts10.User.ProjectsV2.Drafts.route", expected: 4) { Benchmark.consume(GitHubContracts10.User.ProjectsV2.Drafts.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GitHubContracts10.User.Get.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Get.route) }
            Self.record("GitHubContracts10.User.Update.route", expected: 2) { Benchmark.consume(GitHubContracts10.User.Update.route) }
            Self.record("GitHubContracts10.User.GetAccountId.route", expected: 3) { Benchmark.consume(GitHubContracts10.User.GetAccountId.route) }
            Self.record("GitHubContracts10.Users.ProjectsV2.Fields.List.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.ProjectsV2.Fields.List.route) }
            Self.record("GitHubContracts10.Users.ProjectsV2.Fields.Create.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.ProjectsV2.Fields.Create.route) }
            Self.record("GitHubContracts10.Users.ProjectsV2.Fields.Get.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.ProjectsV2.Fields.Get.route) }
            Self.record("GitHubContracts10.Users.ProjectsV2.Items.List.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.ProjectsV2.Items.List.route) }
            Self.record("GitHubContracts10.Users.ProjectsV2.Items.Create.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.ProjectsV2.Items.Create.route) }
            Self.record("GitHubContracts10.Users.ProjectsV2.Items.Get.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.ProjectsV2.Items.Get.route) }
            Self.record("GitHubContracts10.Users.ProjectsV2.Items.Update.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.ProjectsV2.Items.Update.route) }
            Self.record("GitHubContracts10.Users.ProjectsV2.Items.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.ProjectsV2.Items.Delete.route) }
            Self.record("GitHubContracts10.Users.ProjectsV2.Views.Items.List.route", expected: 5) { Benchmark.consume(GitHubContracts10.Users.ProjectsV2.Views.Items.List.route) }
            Self.record("GitHubContracts10.Users.ProjectsV2.ViewsProjectNumber.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.ProjectsV2.ViewsProjectNumber.route) }
            Self.record("GitHubContracts10.Users.ProjectsV2.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.ProjectsV2.List.route) }
            Self.record("GitHubContracts10.Users.ProjectsV2.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.ProjectsV2.Get.route) }
            Self.record("GitHubContracts10.Users.Attestations.BulkList.Create.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Attestations.BulkList.Create.route) }
            Self.record("GitHubContracts10.Users.Attestations.DeleteRequest.Create.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Attestations.DeleteRequest.Create.route) }
            Self.record("GitHubContracts10.Users.Attestations.Digest.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Attestations.Digest.Delete.route) }
            Self.record("GitHubContracts10.Users.Attestations.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Attestations.Delete.route) }
            Self.record("GitHubContracts10.Users.Attestations.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Attestations.Get.route) }
            Self.record("GitHubContracts10.Users.CopilotSpaces.Collaborators.Get.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.Collaborators.Get.route) }
            Self.record("GitHubContracts10.Users.CopilotSpaces.Collaborators.Create.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.Collaborators.Create.route) }
            Self.record("GitHubContracts10.Users.CopilotSpaces.Collaborators.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.Collaborators.Replace.route) }
            Self.record("GitHubContracts10.Users.CopilotSpaces.Collaborators.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.Collaborators.Delete.route) }
            Self.record("GitHubContracts10.Users.CopilotSpaces.Resources.GetUsernameSpaceNumber.route", expected: 4) {
                Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.Resources.GetUsernameSpaceNumber.route)
            }
            Self.record("GitHubContracts10.Users.CopilotSpaces.Resources.Create.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.Resources.Create.route) }
            Self.record("GitHubContracts10.Users.CopilotSpaces.Resources.GetUsernameSpaceNumberSpaceResourceId.route", expected: 4) {
                Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.Resources.GetUsernameSpaceNumberSpaceResourceId.route)
            }
            Self.record("GitHubContracts10.Users.CopilotSpaces.Resources.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.Resources.Replace.route) }
            Self.record("GitHubContracts10.Users.CopilotSpaces.Resources.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.Resources.Delete.route) }
            Self.record("GitHubContracts10.Users.CopilotSpaces.GetUsernameQuery.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.GetUsernameQuery.route) }
            Self.record("GitHubContracts10.Users.CopilotSpaces.Create.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.Create.route) }
            Self.record("GitHubContracts10.Users.CopilotSpaces.GetUsernameSpaceNumber.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.GetUsernameSpaceNumber.route) }
            Self.record("GitHubContracts10.Users.CopilotSpaces.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.Replace.route) }
            Self.record("GitHubContracts10.Users.CopilotSpaces.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.CopilotSpaces.Delete.route) }
            Self.record("GitHubContracts10.Users.Docker.Conflicts.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Docker.Conflicts.List.route) }
            Self.record("GitHubContracts10.Users.Events.Orgs.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Events.Orgs.List.route) }
            Self.record("GitHubContracts10.Users.Events.Public.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Events.Public.List.route) }
            Self.record("GitHubContracts10.Users.Events.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Events.List.route) }
            Self.record("GitHubContracts10.Users.Followers.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Followers.List.route) }
            Self.record("GitHubContracts10.Users.Following.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Following.List.route) }
            Self.record("GitHubContracts10.Users.Following.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Following.Get.route) }
            Self.record("GitHubContracts10.Users.Gists.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Gists.List.route) }
            Self.record("GitHubContracts10.Users.GpgKeys.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.GpgKeys.List.route) }
            Self.record("GitHubContracts10.Users.Hovercard.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Hovercard.Get.route) }
            Self.record("GitHubContracts10.Users.Installation.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Installation.Get.route) }
            Self.record("GitHubContracts10.Users.Keys.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Keys.List.route) }
            Self.record("GitHubContracts10.Users.Orgs.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Orgs.List.route) }
            Self.record("GitHubContracts10.Users.Packages.Versions.List.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.Packages.Versions.List.route) }
            Self.record("GitHubContracts10.Users.Packages.Versions.Get.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.Packages.Versions.Get.route) }
            Self.record("GitHubContracts10.Users.Packages.Versions.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.Packages.Versions.Delete.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("GitHubContracts10.Users.Packages.Versions.Restore.route", expected: 5) { Benchmark.consume(GitHubContracts10.Users.Packages.Versions.Restore.route) }
            Self.record("GitHubContracts10.Users.Packages.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Packages.List.route) }
            Self.record("GitHubContracts10.Users.Packages.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Packages.Get.route) }
            Self.record("GitHubContracts10.Users.Packages.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Packages.Delete.route) }
            Self.record("GitHubContracts10.Users.Packages.Restore.route", expected: 4) { Benchmark.consume(GitHubContracts10.Users.Packages.Restore.route) }
            Self.record("GitHubContracts10.Users.ReceivedEvents.Public.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.ReceivedEvents.Public.List.route) }
            Self.record("GitHubContracts10.Users.ReceivedEvents.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.ReceivedEvents.List.route) }
            Self.record("GitHubContracts10.Users.Repos.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Repos.List.route) }
            Self.record("GitHubContracts10.Users.Settings.Billing.AiCredit.Usage.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Settings.Billing.AiCredit.Usage.Get.route) }
            Self.record("GitHubContracts10.Users.Settings.Billing.PremiumRequest.Usage.Get.route", expected: 3) {
                Benchmark.consume(GitHubContracts10.Users.Settings.Billing.PremiumRequest.Usage.Get.route)
            }
            Self.record("GitHubContracts10.Users.Settings.Billing.Usage.Summary.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Settings.Billing.Usage.Summary.Get.route) }
            Self.record("GitHubContracts10.Users.Settings.Billing.Usage.Get.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Settings.Billing.Usage.Get.route) }
            Self.record("GitHubContracts10.Users.SocialAccounts.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.SocialAccounts.List.route) }
            Self.record("GitHubContracts10.Users.SshSigningKeys.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.SshSigningKeys.List.route) }
            Self.record("GitHubContracts10.Users.Starred.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Starred.List.route) }
            Self.record("GitHubContracts10.Users.Starred.Timed.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Starred.Timed.route) }
            Self.record("GitHubContracts10.Users.Subscriptions.List.route", expected: 3) { Benchmark.consume(GitHubContracts10.Users.Subscriptions.List.route) }
            Self.record("GitHubContracts10.Users.List.route", expected: 2) { Benchmark.consume(GitHubContracts10.Users.List.route) }
            Self.record("GitHubContracts10.Users.Get.route", expected: 2) { Benchmark.consume(GitHubContracts10.Users.Get.route) }
        }
    }
#endif
