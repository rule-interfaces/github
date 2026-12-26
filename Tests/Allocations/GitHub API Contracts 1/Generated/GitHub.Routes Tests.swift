#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GitHub_API_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GitHubContracts1.Orgs.Actions.Cache.Usage.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Cache.Usage.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.List.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Cache.UsageByRepository.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions.List.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions.Get.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Versions.Delete.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.List.route", expected: 3) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.List.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Delete.route", expected: 3) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Images.Custom.Delete.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Images.GithubOwned.List.route", expected: 3) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Images.GithubOwned.List.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Images.Partner.List.route", expected: 3) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Images.Partner.List.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Limits.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Limits.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.MachineSizes.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.MachineSizes.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Platforms.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Platforms.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Create.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Create.route) }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Get.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Update.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Update.route) }
            Self.record("GitHubContracts1.Orgs.Actions.HostedRunners.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.HostedRunners.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.List.route", expected: 3) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.List.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.Create.route", expected: 3) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.Create.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.Delete.route", expected: 3) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Oidc.Customization.Properties.Repo.Delete.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Oidc.Customization.Sub.Replace.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention.Get.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.ArtifactAndLogRetention.Replace.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.ForkPrContributorApproval.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.ForkPrContributorApproval.Get.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.ForkPrContributorApproval.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.ForkPrContributorApproval.Replace.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Get.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.ForkPrWorkflowsPrivateRepos.Replace.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.Repositories.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.Repositories.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.Repositories.ReplaceOrgRequest.route", expected: 3) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.Repositories.ReplaceOrgRequest.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.Repositories.ReplaceOrgRepositoryId.route", expected: 3) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.Repositories.ReplaceOrgRepositoryId.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.Repositories.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.Repositories.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.SelectedActions.Get.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.SelectedActions.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.SelectedActions.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.SelectedActions.Replace.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.List.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.List.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.ReplaceOrgRequest.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.ReplaceOrgRequest.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.ReplaceOrgRepositoryId.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.ReplaceOrgRepositoryId.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Repositories.Delete.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Get.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Get.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Replace.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.SelfHostedRunners.Replace.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.Workflow.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.Workflow.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.Workflow.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.Workflow.Replace.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Permissions.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Permissions.Replace.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Policies.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Policies.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Policies.Create.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Policies.Create.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Policies.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Policies.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Policies.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Policies.Replace.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Policies.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Policies.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.HostedRunners.List.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.HostedRunners.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.List.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.ReplaceOrgRunnerGroupIdRequest.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.ReplaceOrgRunnerGroupIdRequest.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.ReplaceOrgRunnerGroupIdRepositoryId.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.ReplaceOrgRunnerGroupIdRepositoryId.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Delete.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.Repositories.Delete.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.List.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.ReplaceOrgRunnerGroupIdRequest.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.ReplaceOrgRunnerGroupIdRequest.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.ReplaceOrgRunnerGroupIdRunnerId.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.ReplaceOrgRunnerGroupIdRunnerId.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.Runners.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.Create.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.Create.route) }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.Update.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.Update.route) }
            Self.record("GitHubContracts1.Orgs.Actions.RunnerGroups.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.RunnerGroups.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.Deprecations.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.Deprecations.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.Downloads.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.Downloads.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.GenerateJitconfig.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.GenerateJitconfig.Create.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.RegistrationToken.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.RegistrationToken.Create.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.RemoveToken.Create.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.RemoveToken.Create.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.Labels.List.route", expected: 5) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.Labels.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.Labels.Create.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.Labels.Create.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.Labels.Replace.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.Labels.Replace.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.Labels.DeleteOrgRunnerId.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.Labels.DeleteOrgRunnerId.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.Labels.DeleteOrgRunnerIdName.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.Labels.DeleteOrgRunnerIdName.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.Get.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Runners.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Runners.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Secrets.PublicKey.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Secrets.PublicKey.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Secrets.Repositories.List.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Secrets.Repositories.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Secrets.Repositories.ReplaceOrgSecretNameRequest.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Secrets.Repositories.ReplaceOrgSecretNameRequest.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Secrets.Repositories.ReplaceOrgSecretNameRepositoryId.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Secrets.Repositories.ReplaceOrgSecretNameRepositoryId.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Secrets.Repositories.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Secrets.Repositories.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Secrets.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Secrets.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Secrets.Get.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Secrets.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Secrets.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Secrets.Replace.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Secrets.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Secrets.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Variables.Repositories.List.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Variables.Repositories.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Variables.Repositories.ReplaceOrgNameRequest.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Variables.Repositories.ReplaceOrgNameRequest.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Variables.Repositories.ReplaceOrgNameRepositoryId.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Actions.Variables.Repositories.ReplaceOrgNameRepositoryId.route)
            }
            Self.record("GitHubContracts1.Orgs.Actions.Variables.Repositories.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Variables.Repositories.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Variables.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Variables.List.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Variables.Create.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Variables.Create.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Variables.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Variables.Get.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Variables.Update.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Variables.Update.route) }
            Self.record("GitHubContracts1.Orgs.Actions.Variables.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Actions.Variables.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Secrets.PublicKey.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Secrets.PublicKey.Get.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Secrets.Repositories.List.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Secrets.Repositories.List.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Secrets.Repositories.ReplaceOrgSecretNameRequest.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Agents.Secrets.Repositories.ReplaceOrgSecretNameRequest.route)
            }
            Self.record("GitHubContracts1.Orgs.Agents.Secrets.Repositories.ReplaceOrgSecretNameRepositoryId.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Agents.Secrets.Repositories.ReplaceOrgSecretNameRepositoryId.route)
            }
            Self.record("GitHubContracts1.Orgs.Agents.Secrets.Repositories.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Secrets.Repositories.Delete.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GitHubContracts1.Orgs.Agents.Secrets.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Secrets.List.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Secrets.Get.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Secrets.Get.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Secrets.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Secrets.Replace.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Secrets.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Secrets.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Variables.Repositories.List.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Variables.Repositories.List.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Variables.Repositories.ReplaceOrgNameRequest.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Agents.Variables.Repositories.ReplaceOrgNameRequest.route)
            }
            Self.record("GitHubContracts1.Orgs.Agents.Variables.Repositories.ReplaceOrgNameRepositoryId.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Agents.Variables.Repositories.ReplaceOrgNameRepositoryId.route)
            }
            Self.record("GitHubContracts1.Orgs.Agents.Variables.Repositories.Delete.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Variables.Repositories.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Variables.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Variables.List.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Variables.Create.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Variables.Create.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Variables.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Variables.Get.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Variables.Update.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Variables.Update.route) }
            Self.record("GitHubContracts1.Orgs.Agents.Variables.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Agents.Variables.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Create.route", expected: 5) {
                Benchmark.consume(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.Create.route)
            }
            Self.record("GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.List.route", expected: 5) {
                Benchmark.consume(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Jobs.List.route)
            }
            Self.record("GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Update.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Cluster.Update.route)
            }
            Self.record("GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Create.route", expected: 4) {
                Benchmark.consume(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecord.Create.route)
            }
            Self.record("GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Create.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecord.Create.route) }
            Self.record("GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecords.List.route", expected: 5) {
                Benchmark.consume(GitHubContracts1.Orgs.Artifacts.Metadata.DeploymentRecords.List.route)
            }
            Self.record("GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords.List.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Artifacts.Metadata.StorageRecords.List.route) }
            Self.record("GitHubContracts1.Orgs.Attestations.BulkList.Create.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Attestations.BulkList.Create.route) }
            Self.record("GitHubContracts1.Orgs.Attestations.DeleteRequest.Create.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Attestations.DeleteRequest.Create.route) }
            Self.record("GitHubContracts1.Orgs.Attestations.Digest.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Attestations.Digest.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Attestations.Repositories.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Attestations.Repositories.List.route) }
            Self.record("GitHubContracts1.Orgs.Attestations.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Attestations.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Attestations.Get.route", expected: 4) { Benchmark.consume(GitHubContracts1.Orgs.Attestations.Get.route) }
            Self.record("GitHubContracts1.Orgs.Blocks.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Blocks.List.route) }
            Self.record("GitHubContracts1.Orgs.Blocks.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Blocks.Get.route) }
            Self.record("GitHubContracts1.Orgs.Blocks.Replace.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Blocks.Replace.route) }
            Self.record("GitHubContracts1.Orgs.Blocks.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Blocks.Delete.route) }
            Self.record("GitHubContracts1.Orgs.Campaigns.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Campaigns.List.route) }
            Self.record("GitHubContracts1.Orgs.Campaigns.Create.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Campaigns.Create.route) }
            Self.record("GitHubContracts1.Orgs.Campaigns.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Campaigns.Get.route) }
            Self.record("GitHubContracts1.Orgs.Campaigns.Update.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Campaigns.Update.route) }
            Self.record("GitHubContracts1.Orgs.Campaigns.Delete.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.Campaigns.Delete.route) }
            Self.record("GitHubContracts1.Orgs.CodeScanning.AiScan.Get.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.CodeScanning.AiScan.Get.route) }
            Self.record("GitHubContracts1.Orgs.CodeScanning.AiScan.Update.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.CodeScanning.AiScan.Update.route) }
            Self.record("GitHubContracts1.Orgs.CodeScanning.Alerts.List.route", expected: 3) { Benchmark.consume(GitHubContracts1.Orgs.CodeScanning.Alerts.List.route) }
        }
    }
#endif
