#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts3.Orgs.OrganizationRoles.Teams.DeleteOrgTeamSlug.route", expected: 4) {
                Benchmark.consume(GitHubContracts3.Orgs.OrganizationRoles.Teams.DeleteOrgTeamSlug.route)
            }
            Self.record("GitHubContracts3.Orgs.OrganizationRoles.Teams.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.OrganizationRoles.Teams.Replace.route) }
            Self.record("GitHubContracts3.Orgs.OrganizationRoles.Teams.DeleteOrgTeamSlugRoleId.route", expected: 4) {
                Benchmark.consume(GitHubContracts3.Orgs.OrganizationRoles.Teams.DeleteOrgTeamSlugRoleId.route)
            }
            Self.record("GitHubContracts3.Orgs.OrganizationRoles.Teams.List.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.OrganizationRoles.Teams.List.route) }
            Self.record("GitHubContracts3.Orgs.OrganizationRoles.Users.DeleteOrgUsername.route", expected: 4) {
                Benchmark.consume(GitHubContracts3.Orgs.OrganizationRoles.Users.DeleteOrgUsername.route)
            }
            Self.record("GitHubContracts3.Orgs.OrganizationRoles.Users.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.OrganizationRoles.Users.Replace.route) }
            Self.record("GitHubContracts3.Orgs.OrganizationRoles.Users.DeleteOrgUsernameRoleId.route", expected: 4) {
                Benchmark.consume(GitHubContracts3.Orgs.OrganizationRoles.Users.DeleteOrgUsernameRoleId.route)
            }
            Self.record("GitHubContracts3.Orgs.OrganizationRoles.Users.List.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.OrganizationRoles.Users.List.route) }
            Self.record("GitHubContracts3.Orgs.OrganizationRoles.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.OrganizationRoles.List.route) }
            Self.record("GitHubContracts3.Orgs.OrganizationRoles.Get.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.OrganizationRoles.Get.route) }
            Self.record("GitHubContracts3.Orgs.OutsideCollaborators.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.OutsideCollaborators.List.route) }
            Self.record("GitHubContracts3.Orgs.OutsideCollaborators.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.OutsideCollaborators.Replace.route) }
            Self.record("GitHubContracts3.Orgs.OutsideCollaborators.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.OutsideCollaborators.Delete.route) }
            Self.record("GitHubContracts3.Orgs.Packages.Versions.List.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Packages.Versions.List.route) }
            Self.record("GitHubContracts3.Orgs.Packages.Versions.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Packages.Versions.Get.route) }
            Self.record("GitHubContracts3.Orgs.Packages.Versions.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Packages.Versions.Delete.route) }
            Self.record("GitHubContracts3.Orgs.Packages.Versions.Restore.route", expected: 5) { Benchmark.consume(GitHubContracts3.Orgs.Packages.Versions.Restore.route) }
            Self.record("GitHubContracts3.Orgs.Packages.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Packages.List.route) }
            Self.record("GitHubContracts3.Orgs.Packages.Get.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Packages.Get.route) }
            Self.record("GitHubContracts3.Orgs.Packages.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Packages.Delete.route) }
            Self.record("GitHubContracts3.Orgs.Packages.Restore.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Packages.Restore.route) }
            Self.record("GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts3.Orgs.PersonalAccessTokenRequests.Repositories.List.route)
            }
            Self.record("GitHubContracts3.Orgs.PersonalAccessTokenRequests.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PersonalAccessTokenRequests.List.route) }
            Self.record("GitHubContracts3.Orgs.PersonalAccessTokenRequests.Create.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PersonalAccessTokenRequests.Create.route) }
            Self.record("GitHubContracts3.Orgs.PersonalAccessTokenRequests.Update.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PersonalAccessTokenRequests.Update.route) }
            Self.record("GitHubContracts3.Orgs.PersonalAccessTokens.Repositories.List.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.PersonalAccessTokens.Repositories.List.route) }
            Self.record("GitHubContracts3.Orgs.PersonalAccessTokens.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PersonalAccessTokens.List.route) }
            Self.record("GitHubContracts3.Orgs.PersonalAccessTokens.Create.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PersonalAccessTokens.Create.route) }
            Self.record("GitHubContracts3.Orgs.PersonalAccessTokens.Update.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PersonalAccessTokens.Update.route) }
            Self.record("GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.PrivateRegistries.PublicKey.Get.route) }
            Self.record("GitHubContracts3.Orgs.PrivateRegistries.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PrivateRegistries.List.route) }
            Self.record("GitHubContracts3.Orgs.PrivateRegistries.Create.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PrivateRegistries.Create.route) }
            Self.record("GitHubContracts3.Orgs.PrivateRegistries.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.PrivateRegistries.Get.route) }
            Self.record("GitHubContracts3.Orgs.PrivateRegistries.Update.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PrivateRegistries.Update.route) }
            Self.record("GitHubContracts3.Orgs.PrivateRegistries.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PrivateRegistries.Delete.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.Fields.List.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.Fields.List.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.Fields.Create.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.Fields.Create.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.Fields.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.Fields.Get.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.Items.List.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.Items.List.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.Items.Create.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.Items.Create.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.Items.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.Items.Get.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.Items.Update.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.Items.Update.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.Items.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.Items.Delete.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.Views.Items.List.route", expected: 5) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.Views.Items.List.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.Views.Create.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.Views.Create.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.List.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.Get.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.Get.route) }
            Self.record("GitHubContracts3.Orgs.ProjectsV2.Drafts.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.ProjectsV2.Drafts.route) }
            Self.record("GitHubContracts3.Orgs.Properties.Installations.Schema.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Properties.Installations.Schema.List.route) }
            Self.record("GitHubContracts3.Orgs.Properties.Installations.Values.UpdateOrgRequest.route", expected: 3) {
                Benchmark.consume(GitHubContracts3.Orgs.Properties.Installations.Values.UpdateOrgRequest.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GitHubContracts3.Orgs.Properties.Installations.Values.UpdateOrgPropertyName.route", expected: 3) {
                Benchmark.consume(GitHubContracts3.Orgs.Properties.Installations.Values.UpdateOrgPropertyName.route)
            }
            Self.record("GitHubContracts3.Orgs.Properties.Installations.Values.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Properties.Installations.Values.Delete.route) }
            Self.record("GitHubContracts3.Orgs.Properties.Installations.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Properties.Installations.List.route) }
            Self.record("GitHubContracts3.Orgs.Properties.Installations.Create.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Properties.Installations.Create.route) }
            Self.record("GitHubContracts3.Orgs.Properties.Schema.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Properties.Schema.List.route) }
            Self.record("GitHubContracts3.Orgs.Properties.Schema.Update.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Properties.Schema.Update.route) }
            Self.record("GitHubContracts3.Orgs.Properties.Schema.Get.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Properties.Schema.Get.route) }
            Self.record("GitHubContracts3.Orgs.Properties.Schema.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Properties.Schema.Replace.route) }
            Self.record("GitHubContracts3.Orgs.Properties.Schema.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Properties.Schema.Delete.route) }
            Self.record("GitHubContracts3.Orgs.Properties.Values.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Properties.Values.List.route) }
            Self.record("GitHubContracts3.Orgs.Properties.Values.Update.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Properties.Values.Update.route) }
            Self.record("GitHubContracts3.Orgs.PublicMembers.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PublicMembers.List.route) }
            Self.record("GitHubContracts3.Orgs.PublicMembers.Get.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PublicMembers.Get.route) }
            Self.record("GitHubContracts3.Orgs.PublicMembers.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PublicMembers.Replace.route) }
            Self.record("GitHubContracts3.Orgs.PublicMembers.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.PublicMembers.Delete.route) }
            Self.record("GitHubContracts3.Orgs.Repos.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Repos.List.route) }
            Self.record("GitHubContracts3.Orgs.Repos.Create.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Repos.Create.route) }
            Self.record("GitHubContracts3.Orgs.Rulesets.RuleSuites.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Rulesets.RuleSuites.List.route) }
            Self.record("GitHubContracts3.Orgs.Rulesets.RuleSuites.Get.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Rulesets.RuleSuites.Get.route) }
            Self.record("GitHubContracts3.Orgs.Rulesets.History.List.route", expected: 5) { Benchmark.consume(GitHubContracts3.Orgs.Rulesets.History.List.route) }
            Self.record("GitHubContracts3.Orgs.Rulesets.History.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Rulesets.History.Get.route) }
            Self.record("GitHubContracts3.Orgs.Rulesets.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Rulesets.List.route) }
            Self.record("GitHubContracts3.Orgs.Rulesets.Create.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Rulesets.Create.route) }
            Self.record("GitHubContracts3.Orgs.Rulesets.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Rulesets.Get.route) }
            Self.record("GitHubContracts3.Orgs.Rulesets.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Rulesets.Replace.route) }
            Self.record("GitHubContracts3.Orgs.Rulesets.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Rulesets.Delete.route) }
            Self.record("GitHubContracts3.Orgs.SecretScanning.Alerts.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.SecretScanning.Alerts.List.route) }
            Self.record("GitHubContracts3.Orgs.SecretScanning.CustomPatterns.DryRuns.Create.route", expected: 3) {
                Benchmark.consume(GitHubContracts3.Orgs.SecretScanning.CustomPatterns.DryRuns.Create.route)
            }
            Self.record("GitHubContracts3.Orgs.SecretScanning.CustomPatterns.DryRuns.Get.route", expected: 3) {
                Benchmark.consume(GitHubContracts3.Orgs.SecretScanning.CustomPatterns.DryRuns.Get.route)
            }
            Self.record("GitHubContracts3.Orgs.SecretScanning.CustomPatterns.DryRuns.Delete.route", expected: 3) {
                Benchmark.consume(GitHubContracts3.Orgs.SecretScanning.CustomPatterns.DryRuns.Delete.route)
            }
            Self.record("GitHubContracts3.Orgs.SecretScanning.CustomPatterns.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.SecretScanning.CustomPatterns.List.route) }
            Self.record("GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Create.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Create.route) }
            Self.record("GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Delete.route) }
            Self.record("GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Update.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.SecretScanning.CustomPatterns.Update.route) }
            Self.record("GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Get.route)
            }
            Self.record("GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Update.route", expected: 4) {
                Benchmark.consume(GitHubContracts3.Orgs.SecretScanning.PatternConfigurations.Update.route)
            }
            Self.record("GitHubContracts3.Orgs.SecurityAdvisories.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.SecurityAdvisories.List.route) }
            Self.record("GitHubContracts3.Orgs.SecurityManagers.Teams.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.SecurityManagers.Teams.Replace.route) }
            Self.record("GitHubContracts3.Orgs.SecurityManagers.Teams.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.SecurityManagers.Teams.Delete.route) }
            Self.record("GitHubContracts3.Orgs.SecurityManagers.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.SecurityManagers.List.route) }
            Self.record("GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.List.route)
            }
            Self.record("GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.ReplaceOrgRequest.route", expected: 4) {
                Benchmark.consume(GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.ReplaceOrgRequest.route)
            }
            Self.record("GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.ReplaceOrgRepositoryId.route", expected: 4) {
                Benchmark.consume(GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.ReplaceOrgRepositoryId.route)
            }
            Self.record("GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts3.Orgs.Settings.ImmutableReleases.Repositories.Delete.route)
            }
            Self.record("GitHubContracts3.Orgs.Settings.ImmutableReleases.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Settings.ImmutableReleases.Get.route) }
            Self.record("GitHubContracts3.Orgs.Settings.ImmutableReleases.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Settings.ImmutableReleases.Replace.route) }
            Self.record("GitHubContracts3.Orgs.Settings.NetworkConfigurations.List.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Settings.NetworkConfigurations.List.route) }
            Self.record("GitHubContracts3.Orgs.Settings.NetworkConfigurations.Create.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Settings.NetworkConfigurations.Create.route) }
            Self.record("GitHubContracts3.Orgs.Settings.NetworkConfigurations.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Settings.NetworkConfigurations.Get.route) }
            Self.record("GitHubContracts3.Orgs.Settings.NetworkConfigurations.Update.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Settings.NetworkConfigurations.Update.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GitHubContracts3.Orgs.Settings.NetworkConfigurations.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Settings.NetworkConfigurations.Delete.route) }
            Self.record("GitHubContracts3.Orgs.Settings.NetworkSettings.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Settings.NetworkSettings.Get.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Copilot.Customizations.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Copilot.Customizations.Get.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Copilot.Customizations.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Copilot.Customizations.Replace.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Copilot.Customizations.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Copilot.Customizations.Delete.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Invitations.List.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Invitations.List.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Members.List.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Members.List.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Memberships.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Memberships.Get.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Memberships.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Memberships.Replace.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Memberships.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Memberships.Delete.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Repos.List.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Repos.List.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Repos.Get.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Repos.Get.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Repos.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Repos.Replace.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Repos.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Repos.Delete.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Teams.List.route", expected: 4) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Teams.List.route) }
            Self.record("GitHubContracts3.Orgs.Teams.List.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Teams.List.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Create.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Create.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Get.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Get.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Update.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Update.route) }
            Self.record("GitHubContracts3.Orgs.Teams.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts3.Orgs.Teams.Delete.route) }
        }
    }
#endif
