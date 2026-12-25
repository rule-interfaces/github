# github-api

Use this package when your code talks to the GitHub API and you want each capability as a value you can inject and replace in tests, without this package choosing HTTP, authentication or storage for you.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/github-api", branch: "main")`
- `.product(name: "GitHub API", package: "github-api")`
- `.product(name: "GitHub API App", package: "github-api")`, which needs `traits: ["App"]` on the `.package` line
- `.product(name: "GitHub API CLI", package: "github-api")`, which needs `traits: ["CLI"]` on the `.package` line
- `.product(name: "GitHub API HTTP Client", package: "github-api")`
- `.product(name: "GitHub API Git", package: "github-api")`, which needs `traits: ["Git"]` on the `.package` line
- `.product(name: "GitHub API Identity", package: "github-api")`, which needs `traits: ["Identity"]` on the `.package` line

## Products

- `GitHub API` (library)
- `GitHub API App` (library)
- `GitHub API CLI` (library)
- `GitHub API HTTP Client` (library)
- `GitHub API Git` (library)
- `GitHub API Identity` (library)

## Traits

- `App`
- `CLI`
- `Git`
- `HTTPClient`
- `Identity`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### GitHub_API

- `GitHub.API` (struct)
- `GitHub.API.Interface` (protocol)
- `GitHub.API.Branch` (enum)
- `GitHub.API.Branch.Compare` (struct)
- `GitHub.API.Branch.Compare.Part` (struct)
- `GitHub.API.Branch.Compare.Part.Buffer` (typealias)
- `GitHub.API.Branch.Compare.Part.Failure` (typealias)
- `GitHub.API.Branch.Compare.Part.Input` (typealias)
- `GitHub.API.Branch.Compare.Part.Output` (typealias)
- `GitHub.API.Branch.Comparison` (struct)
- `GitHub.API.Branch.Comparison.Coder` (struct)
- `GitHub.API.Branch.Head` (struct)
- `GitHub.API.Branch.Head.Coder` (struct)
- `GitHub.API.Branch.Name` (typealias)
- `GitHub.API.Branch.Page` (struct)
- `GitHub.API.Branch.Page.Part` (struct)
- `GitHub.API.Branch.Page.Part.Buffer` (typealias)
- `GitHub.API.Branch.Page.Part.Failure` (typealias)
- `GitHub.API.Branch.Page.Part.Input` (typealias)
- `GitHub.API.Branch.Page.Part.Output` (typealias)
- `GitHub.API.Branch.Part` (struct)
- `GitHub.API.Branch.Part.Buffer` (typealias)
- `GitHub.API.Branch.Part.Failure` (typealias)
- `GitHub.API.Branch.Part.Input` (typealias)
- `GitHub.API.Branch.Part.Output` (typealias)
- `GitHub.API.Branch.Summary` (struct)
- `GitHub.API.Branch.Summary.Coder` (struct)
- `GitHub.API.Branches` (struct)
- `GitHub.API.Branches.Interface` (protocol)
- `GitHub.API.Commit` (struct)
- `GitHub.API.Commit.Author` (struct)
- `GitHub.API.Commit.Author.Address` (typealias)
- `GitHub.API.Commit.Author.Coder` (struct)
- `GitHub.API.Commit.Authors` (struct)
- `GitHub.API.Commit.Authors.Answer` (struct)
- `GitHub.API.Commit.Authors.Answer.Coder` (struct)
- `GitHub.API.Commit.Authors.Coder` (struct)
- `GitHub.API.Commit.Authorship` (struct)
- `GitHub.API.Commit.Authorship.Coder` (struct)
- `GitHub.API.Commit.Coder` (struct)
- `GitHub.API.Commit.Page` (struct)
- `GitHub.API.Commit.Page.Part` (struct)
- `GitHub.API.Commit.Page.Part.Buffer` (typealias)
- `GitHub.API.Commit.Page.Part.Failure` (typealias)
- `GitHub.API.Commit.Page.Part.Input` (typealias)
- `GitHub.API.Commit.Page.Part.Output` (typealias)
- `GitHub.API.Commit.Part` (struct)
- `GitHub.API.Commit.Part.Buffer` (typealias)
- `GitHub.API.Commit.Part.Failure` (typealias)
- `GitHub.API.Commit.Part.Input` (typealias)
- `GitHub.API.Commit.Part.Output` (typealias)
- `GitHub.API.Commit.Range` (struct)
- `GitHub.API.Commit.Range.Part` (struct)
- `GitHub.API.Commit.Range.Part.Buffer` (typealias)
- `GitHub.API.Commit.Range.Part.Failure` (typealias)
- `GitHub.API.Commit.Range.Part.Input` (typealias)
- `GitHub.API.Commit.Range.Part.Output` (typealias)
- `GitHub.API.Commit.Reference` (typealias)
- `GitHub.API.Failure` (enum)
- `GitHub.API.Failure.Refusal` (struct)
- `GitHub.API.Failure.Refusal.Body` (typealias)
- `GitHub.API.Failure.Refusal.Buffer` (typealias)
- `GitHub.API.Failure.Refusal.Failure` (typealias)
- `GitHub.API.Failure.Refusal.Input` (typealias)
- `GitHub.API.Failure.Refusal.Output` (typealias)
- `GitHub.API.Installation` (struct)
- `GitHub.API.Installation.Coder` (struct)
- `GitHub.API.Installation.ID` (typealias)
- `GitHub.API.Installation.Part` (struct)
- `GitHub.API.Installation.Part.Buffer` (typealias)
- `GitHub.API.Installation.Part.Failure` (typealias)
- `GitHub.API.Installation.Part.Input` (typealias)
- `GitHub.API.Installation.Part.Output` (typealias)
- `GitHub.API.Installation.Permission` (struct)
- `GitHub.API.Installation.Permissions` (struct)
- `GitHub.API.Installation.Permissions.Coder` (struct)
- `GitHub.API.Installation.Repositories` (struct)
- `GitHub.API.Installation.Repositories.Part` (struct)
- `GitHub.API.Installation.Repositories.Part.Buffer` (typealias)
- `GitHub.API.Installation.Repositories.Part.Failure` (typealias)
- `GitHub.API.Installation.Repositories.Part.Input` (typealias)
- `GitHub.API.Installation.Repositories.Part.Output` (typealias)
- `GitHub.API.Installation.Token` (struct)
- `GitHub.API.Installation.Token.Coder` (struct)
- `GitHub.API.Installations` (struct)
- `GitHub.API.Installations.Interface` (protocol)
- `GitHub.API.Issue` (enum)
- `GitHub.API.Issue.Change` (struct)
- `GitHub.API.Issue.Change.Coder` (struct)
- `GitHub.API.Issue.Comments` (struct)
- `GitHub.API.Issue.Comments.Entry` (struct)
- `GitHub.API.Issue.Comments.Entry.Coder` (struct)
- `GitHub.API.Issue.Comments.Entry.ID` (typealias)
- `GitHub.API.Issue.Comments.Part` (struct)
- `GitHub.API.Issue.Comments.Part.Buffer` (typealias)
- `GitHub.API.Issue.Comments.Part.Failure` (typealias)
- `GitHub.API.Issue.Comments.Part.Input` (typealias)
- `GitHub.API.Issue.Comments.Part.Output` (typealias)
- `GitHub.API.Issue.Draft` (struct)
- `GitHub.API.Issue.Draft.Coder` (struct)
- `GitHub.API.Issue.Listing` (struct)
- `GitHub.API.Issue.Listing.Entry` (struct)
- `GitHub.API.Issue.Listing.Entry.Coder` (struct)
- `GitHub.API.Issue.Listing.Part` (struct)
- `GitHub.API.Issue.Listing.Part.Buffer` (typealias)
- `GitHub.API.Issue.Listing.Part.Failure` (typealias)
- `GitHub.API.Issue.Listing.Part.Input` (typealias)
- `GitHub.API.Issue.Listing.Part.Output` (typealias)
- `GitHub.API.Issue.Note` (struct)
- `GitHub.API.Issue.Note.Coder` (struct)
- `GitHub.API.Issue.Number` (typealias)
- `GitHub.API.Issue.State` (enum)
- `GitHub.API.Issue.Summary` (struct)
- `GitHub.API.Issue.Summary.Coder` (struct)
- `GitHub.API.Issues` (struct)
- `GitHub.API.Issues.Interface` (protocol)
- `GitHub.API.Items` (struct)
- `GitHub.API.Items.Coder` (struct)
- `GitHub.API.Language` (struct)
- `GitHub.API.Language.Coder` (struct)
- `GitHub.API.List` (struct)
- `GitHub.API.List.Reply` (struct)
- `GitHub.API.List.Reply.Body` (typealias)
- `GitHub.API.List.Reply.Buffer` (typealias)
- `GitHub.API.List.Reply.Failure` (typealias)
- `GitHub.API.List.Reply.Input` (typealias)
- `GitHub.API.List.Reply.Output` (typealias)
- `GitHub.API.Listed` (protocol)
- `GitHub.API.Message` (struct)
- `GitHub.API.Message.Coder` (struct)
- `GitHub.API.OAuth` (enum)
- `GitHub.API.OAuth.API` (struct)
- `GitHub.API.OAuth.API.Interface` (protocol)
- `GitHub.API.OAuth.Authorization` (struct)
- `GitHub.API.OAuth.Exchange` (struct)
- `GitHub.API.OAuth.Exchange.Coder` (struct)
- `GitHub.API.OAuth.Exchange.Error` (struct)
- `GitHub.API.OAuth.Exchange.Refusal` (struct)
- `GitHub.API.OAuth.Exchange.Refusal.Body` (typealias)
- `GitHub.API.OAuth.Exchange.Refusal.Buffer` (typealias)
- `GitHub.API.OAuth.Exchange.Refusal.Failure` (typealias)
- `GitHub.API.OAuth.Exchange.Refusal.Input` (typealias)
- `GitHub.API.OAuth.Exchange.Refusal.Output` (typealias)
- `GitHub.API.OAuth.Token` (struct)
- `GitHub.API.OAuth.Token.Coder` (struct)
- `GitHub.API.Organization` (enum)
- `GitHub.API.Organization.Name` (typealias)
- `GitHub.API.Organization.Part` (struct)
- `GitHub.API.Organization.Part.Buffer` (typealias)
- `GitHub.API.Organization.Part.Failure` (typealias)
- `GitHub.API.Organization.Part.Input` (typealias)
- `GitHub.API.Organization.Part.Output` (typealias)
- `GitHub.API.Organization.Repositories` (struct)
- `GitHub.API.Organization.Repositories.Part` (struct)
- `GitHub.API.Organization.Repositories.Part.Buffer` (typealias)
- `GitHub.API.Organization.Repositories.Part.Failure` (typealias)
- `GitHub.API.Organization.Repositories.Part.Input` (typealias)
- `GitHub.API.Organization.Repositories.Part.Output` (typealias)
- `GitHub.API.Organization.Selection` (enum)
- `GitHub.API.Organizations` (struct)
- `GitHub.API.Organizations.Interface` (protocol)
- `GitHub.API.Owner` (enum)
- `GitHub.API.Owner.ID` (typealias)
- `GitHub.API.Owner.Kind` (enum)
- `GitHub.API.Owner.Login` (typealias)
- `GitHub.API.Owner.Repositories` (struct)
- `GitHub.API.Owner.Repositories.Coder` (struct)
- `GitHub.API.Owner.Repositories.Entry` (struct)
- `GitHub.API.Owner.Repositories.Page` (struct)
- `GitHub.API.Owner.Repositories.Page.Coder` (struct)
- `GitHub.API.Owner.Summary` (struct)
- `GitHub.API.Owner.Summary.Coder` (struct)
- `GitHub.API.Owners` (struct)
- `GitHub.API.Owners.Interface` (protocol)
- `GitHub.API.Page` (enum)
- `GitHub.API.Page.Link` (struct)
- `GitHub.API.Page.Number` (struct)
- `GitHub.API.Page.Size` (struct)
- `GitHub.API.Paged` (protocol)
- `GitHub.API.Project` (enum)
- `GitHub.API.Project.Addition` (struct)
- `GitHub.API.Project.Addition.Coder` (struct)
- `GitHub.API.Project.Item` (struct)
- `GitHub.API.Project.Item.Coder` (struct)
- `GitHub.API.Project.Refusal` (struct)
- `GitHub.API.Project.Refusal.Body` (typealias)
- `GitHub.API.Project.Refusal.Buffer` (typealias)
- `GitHub.API.Project.Refusal.Failure` (typealias)
- `GitHub.API.Project.Refusal.Input` (typealias)
- `GitHub.API.Project.Refusal.Output` (typealias)
- `GitHub.API.Projects` (struct)
- `GitHub.API.Projects.Interface` (protocol)
- `GitHub.API.Queried` (protocol)
- `GitHub.API.Query` (struct)
- `GitHub.API.Query.Body` (typealias)
- `GitHub.API.Query.Buffer` (typealias)
- `GitHub.API.Query.Failure` (typealias)
- `GitHub.API.Query.Input` (typealias)
- `GitHub.API.Query.Output` (typealias)
- `GitHub.API.Repositories` (struct)
- `GitHub.API.Repositories.Interface` (protocol)
- `GitHub.API.Repository` (enum)
- `GitHub.API.Repository.Change` (struct)
- `GitHub.API.Repository.Change.Coder` (struct)
- `GitHub.API.Repository.Collaborator` (enum)
- `GitHub.API.Repository.Collaborator.Addition` (struct)
- `GitHub.API.Repository.Collaborator.Addition.Body` (typealias)
- `GitHub.API.Repository.Collaborator.Addition.Buffer` (typealias)
- `GitHub.API.Repository.Collaborator.Addition.Failure` (typealias)
- `GitHub.API.Repository.Collaborator.Addition.Input` (typealias)
- `GitHub.API.Repository.Collaborator.Addition.Output` (typealias)
- `GitHub.API.Repository.Collaborator.Grant` (struct)
- `GitHub.API.Repository.Collaborator.Grant.Coder` (struct)
- `GitHub.API.Repository.Collaborator.Invitation` (enum)
- `GitHub.API.Repository.Collaborator.Membership` (struct)
- `GitHub.API.Repository.Collaborator.Membership.Body` (typealias)
- `GitHub.API.Repository.Collaborator.Membership.Buffer` (typealias)
- `GitHub.API.Repository.Collaborator.Membership.Failure` (typealias)
- `GitHub.API.Repository.Collaborator.Membership.Input` (typealias)
- `GitHub.API.Repository.Collaborator.Membership.Output` (typealias)
- `GitHub.API.Repository.Collaborator.Permission` (enum)
- `GitHub.API.Repository.Entry` (enum)
- `GitHub.API.Repository.Entry.Coder` (struct)
- `GitHub.API.Repository.ID` (typealias)
- `GitHub.API.Repository.License` (struct)
- `GitHub.API.Repository.License.Coder` (struct)
- `GitHub.API.Repository.Metadata` (struct)
- `GitHub.API.Repository.Metadata.Coder` (struct)
- `GitHub.API.Repository.Name` (typealias)
- `GitHub.API.Repository.Path` (struct)
- `GitHub.API.Repository.Path.Part` (struct)
- `GitHub.API.Repository.Path.Part.Buffer` (typealias)
- `GitHub.API.Repository.Path.Part.Failure` (typealias)
- `GitHub.API.Repository.Path.Part.Input` (typealias)
- `GitHub.API.Repository.Path.Part.Output` (typealias)
- `GitHub.API.Repository.Reporting` (struct)
- `GitHub.API.Repository.Reporting.Coder` (struct)
- `GitHub.API.Repository.Runs` (struct)
- `GitHub.API.Repository.Runs.Part` (struct)
- `GitHub.API.Repository.Runs.Part.Buffer` (typealias)
- `GitHub.API.Repository.Runs.Part.Failure` (typealias)
- `GitHub.API.Repository.Runs.Part.Input` (typealias)
- `GitHub.API.Repository.Runs.Part.Output` (typealias)
- `GitHub.API.Repository.Security` (struct)
- `GitHub.API.Repository.Security.Attachment` (struct)
- `GitHub.API.Repository.Security.Attachment.Coder` (struct)
- `GitHub.API.Repository.Security.Attachment.Reply` (struct)
- `GitHub.API.Repository.Security.Attachment.Reply.Body` (typealias)
- `GitHub.API.Repository.Security.Attachment.Reply.Buffer` (typealias)
- `GitHub.API.Repository.Security.Attachment.Reply.Failure` (typealias)
- `GitHub.API.Repository.Security.Attachment.Reply.Input` (typealias)
- `GitHub.API.Repository.Security.Attachment.Reply.Output` (typealias)
- `GitHub.API.Repository.Security.Attachment.State` (struct)
- `GitHub.API.Repository.Security.Coder` (struct)
- `GitHub.API.Repository.Security.Configuration` (struct)
- `GitHub.API.Repository.Security.Configuration.Coder` (struct)
- `GitHub.API.Repository.Security.Setting` (enum)
- `GitHub.API.Repository.Slug` (struct)
- `GitHub.API.Repository.Slug.Part` (struct)
- `GitHub.API.Repository.Slug.Part.Buffer` (typealias)
- `GitHub.API.Repository.Slug.Part.Failure` (typealias)
- `GitHub.API.Repository.Slug.Part.Input` (typealias)
- `GitHub.API.Repository.Slug.Part.Output` (typealias)
- `GitHub.API.Repository.Sort` (enum)
- `GitHub.API.Repository.Stargazer` (struct)
- `GitHub.API.Repository.Stargazer.Coder` (struct)
- `GitHub.API.Repository.Stargazers` (struct)
- `GitHub.API.Repository.Stargazers.Part` (struct)
- `GitHub.API.Repository.Stargazers.Part.Buffer` (typealias)
- `GitHub.API.Repository.Stargazers.Part.Failure` (typealias)
- `GitHub.API.Repository.Stargazers.Part.Input` (typealias)
- `GitHub.API.Repository.Stargazers.Part.Output` (typealias)
- `GitHub.API.Repository.Summary` (struct)
- `GitHub.API.Repository.Summary.Coder` (struct)
- `GitHub.API.Repository.Visibility` (enum)
- `GitHub.API.Repository.Zipball` (enum)
- `GitHub.API.Repository.Zipball.Answer` (enum)
- `GitHub.API.Repository.Zipball.Answer.Reply` (struct)
- `GitHub.API.Repository.Zipball.Answer.Reply.Body` (typealias)
- `GitHub.API.Repository.Zipball.Answer.Reply.Buffer` (typealias)
- `GitHub.API.Repository.Zipball.Answer.Reply.Failure` (typealias)
- `GitHub.API.Repository.Zipball.Answer.Reply.Input` (typealias)
- `GitHub.API.Repository.Zipball.Answer.Reply.Output` (typealias)
- `GitHub.API.Ruleset` (struct)
- `GitHub.API.Ruleset.Bypass` (struct)
- `GitHub.API.Ruleset.Bypass.Coder` (struct)
- `GitHub.API.Ruleset.Coder` (struct)
- `GitHub.API.Ruleset.Detail` (struct)
- `GitHub.API.Ruleset.Detail.Coder` (struct)
- `GitHub.API.Ruleset.Draft` (struct)
- `GitHub.API.Ruleset.Draft.Coder` (struct)
- `GitHub.API.Ruleset.Rule` (struct)
- `GitHub.API.Ruleset.Rule.Coder` (struct)
- `GitHub.API.Traffic` (enum)
- `GitHub.API.Traffic.Clones` (struct)
- `GitHub.API.Traffic.Clones.Coder` (struct)
- `GitHub.API.Traffic.Interval` (enum)
- `GitHub.API.Traffic.Path` (struct)
- `GitHub.API.Traffic.Path.Coder` (struct)
- `GitHub.API.Traffic.Referrer` (struct)
- `GitHub.API.Traffic.Referrer.Coder` (struct)
- `GitHub.API.Traffic.Sample` (struct)
- `GitHub.API.Traffic.Sample.Coder` (struct)
- `GitHub.API.Traffic.Views` (struct)
- `GitHub.API.Traffic.Views.Coder` (struct)
- `GitHub.API.Traversal` (enum)
- `GitHub.API.Traversal.Duplicate` (enum)
- `GitHub.API.Traversal.Error` (enum)
- `GitHub.API.Traversal.Order` (struct)
- `GitHub.API.User` (enum)
- `GitHub.API.User.API` (struct)
- `GitHub.API.User.API.Interface` (protocol)
- `GitHub.API.User.Account` (struct)
- `GitHub.API.User.Account.Coder` (struct)
- `GitHub.API.User.Account.Kind` (enum)
- `GitHub.API.User.Account.Part` (struct)
- `GitHub.API.User.Account.Part.Buffer` (typealias)
- `GitHub.API.User.Account.Part.Failure` (typealias)
- `GitHub.API.User.Account.Part.Input` (typealias)
- `GitHub.API.User.Account.Part.Output` (typealias)
- `GitHub.API.User.Email` (struct)
- `GitHub.API.User.Email.Coder` (struct)
- `GitHub.API.User.ID` (typealias)
- `GitHub.API.User.Login` (typealias)
- `GitHub.API.User.Part` (struct)
- `GitHub.API.User.Part.Buffer` (typealias)
- `GitHub.API.User.Part.Failure` (typealias)
- `GitHub.API.User.Part.Input` (typealias)
- `GitHub.API.User.Part.Output` (typealias)
- `GitHub.API.User.Profile` (struct)
- `GitHub.API.User.Profile.Coder` (struct)
- `GitHub.API.User.Repositories` (struct)
- `GitHub.API.User.Repositories.Part` (struct)
- `GitHub.API.User.Repositories.Part.Buffer` (typealias)
- `GitHub.API.User.Repositories.Part.Failure` (typealias)
- `GitHub.API.User.Repositories.Part.Input` (typealias)
- `GitHub.API.User.Repositories.Part.Output` (typealias)
- `GitHub.API.User.Selection` (enum)
- `GitHub.API.User.Summary` (struct)
- `GitHub.API.User.Summary.Coder` (struct)
- `GitHub.API.Version` (struct)
- `GitHub.API.Webhook` (struct)
- `GitHub.API.Webhook.Event` (struct)
- `GitHub.API.Webhook.Failure` (enum)
- `GitHub.API.Webhook.Interface` (protocol)
- `GitHub.API.Webhook.Issue` (struct)
- `GitHub.API.Webhook.Push` (struct)
- `GitHub.API.Webhook.Run` (struct)
- `GitHub.API.Webhook.Signature` (struct)
- `GitHub.API.Workflow` (enum)
- `GitHub.API.Workflow.ID` (typealias)
- `GitHub.API.Workflow.Identifier` (enum)
- `GitHub.API.Workflow.Identifier.Part` (struct)
- `GitHub.API.Workflow.Identifier.Part.Buffer` (typealias)
- `GitHub.API.Workflow.Identifier.Part.Failure` (typealias)
- `GitHub.API.Workflow.Identifier.Part.Input` (typealias)
- `GitHub.API.Workflow.Identifier.Part.Output` (typealias)
- `GitHub.API.Workflow.Page` (struct)
- `GitHub.API.Workflow.Page.Part` (struct)
- `GitHub.API.Workflow.Page.Part.Buffer` (typealias)
- `GitHub.API.Workflow.Page.Part.Failure` (typealias)
- `GitHub.API.Workflow.Page.Part.Input` (typealias)
- `GitHub.API.Workflow.Page.Part.Output` (typealias)
- `GitHub.API.Workflow.Run` (enum)
- `GitHub.API.Workflow.Run.ID` (typealias)
- `GitHub.API.Workflow.Run.Job` (struct)
- `GitHub.API.Workflow.Run.Job.Coder` (struct)
- `GitHub.API.Workflow.Run.Job.Conclusion` (enum)
- `GitHub.API.Workflow.Run.Job.Log` (enum)
- `GitHub.API.Workflow.Run.Job.Log.Answer` (enum)
- `GitHub.API.Workflow.Run.Job.Log.Answer.Reply` (struct)
- `GitHub.API.Workflow.Run.Job.Log.Answer.Reply.Body` (typealias)
- `GitHub.API.Workflow.Run.Job.Log.Answer.Reply.Buffer` (typealias)
- `GitHub.API.Workflow.Run.Job.Log.Answer.Reply.Failure` (typealias)
- `GitHub.API.Workflow.Run.Job.Log.Answer.Reply.Input` (typealias)
- `GitHub.API.Workflow.Run.Job.Log.Answer.Reply.Output` (typealias)
- `GitHub.API.Workflow.Run.Job.Log.Failure` (struct)
- `GitHub.API.Workflow.Run.Jobs` (struct)
- `GitHub.API.Workflow.Run.Jobs.Part` (struct)
- `GitHub.API.Workflow.Run.Jobs.Part.Buffer` (typealias)
- `GitHub.API.Workflow.Run.Jobs.Part.Failure` (typealias)
- `GitHub.API.Workflow.Run.Jobs.Part.Input` (typealias)
- `GitHub.API.Workflow.Run.Jobs.Part.Output` (typealias)
- `GitHub.API.Workflow.Run.Status` (enum)
- `GitHub.API.Workflow.Run.Summary` (struct)
- `GitHub.API.Workflow.Run.Summary.Coder` (struct)
- `GitHub.API.Workflow.Runs` (struct)
- `GitHub.API.Workflow.Runs.Part` (struct)
- `GitHub.API.Workflow.Runs.Part.Buffer` (typealias)
- `GitHub.API.Workflow.Runs.Part.Failure` (typealias)
- `GitHub.API.Workflow.Runs.Part.Input` (typealias)
- `GitHub.API.Workflow.Runs.Part.Output` (typealias)
- `GitHub.API.Workflow.Summary` (struct)
- `GitHub.API.Workflow.Summary.Coder` (struct)
- `GitHub.API.Workflow.Trigger` (struct)
- `GitHub.API.Workflow.Trigger.Coder` (struct)
- `GitHub.API.Workflows` (struct)
- `GitHub.API.Workflows.Interface` (protocol)

### GitHub_API_App

- `GitHub.API.App` (struct)
- `GitHub.API.App.Clock` (enum)
- `GitHub.API.App.Error` (enum)
- `GitHub.API.App.Key` (enum)
- `GitHub.API.App.Keychain` (enum)
- `GitHub.API.App.Token` (struct)
- `GitHub.API.App.Token.Coder` (struct)
- `GitHub.API.App.Tokens` (class)
- `GitHub.API.App.Variable` (enum)

### GitHub_API_CLI

- `GitHub.API.CLI` (struct)
- `GitHub.API.CLI.Chunks` (typealias)
- `GitHub.API.CLI.Error` (enum)
- `GitHub.API.CLI.Owners` (enum)

### GitHub_API_HTTP_Client

- `GitHub.API.Validators` (class)

### GitHub_API_Identity

- `GitHub.API.Workflow.Identity` (struct)
- `GitHub.API.Workflow.Identity.Failure` (enum)
- `GitHub.API.Workflow.Identity.Keys` (class)
- `GitHub.API.Workflow.Identity.Request` (struct)
- `GitHub.API.Workflow.Reference` (struct)

## Operations

### `GitHub.API.Branches`

- `list(_:)`: `GET /`
- `head(_:name:)`: `GET /`
- `compare(_:)`: `GET /`
- `delete(_:name:)`: `DELETE /`

### `GitHub.API.Installations`

- `organization(_:)`: `GET /`
- `user(_:)`: `GET /`
- `mint(installation:permissions:)`: `POST /`
- `repositories(_:)`: `GET /`

### `GitHub.API.Issues`

- `comment(_:number:_:)`: `POST /`
- `update(_:number:_:)`: `PATCH /`
- `read(_:number:)`: `GET /`
- `open(_:_:)`: `POST /`
- `comments(_:)`: `GET /`
- `list(_:)`: `GET /`

### `GitHub.API.OAuth.API`

- `exchange(_:)`: `POST /`

### `GitHub.API.Organizations`

- `repositories(_:)`: `GET /`
- `rulesets(_:)`: `GET /`
- `protect(_:_:)`: `POST /`
- `replace(_:ruleset:_:)`: `PUT /`

### `GitHub.API.Owners`

- `repositories(_:)`: `POST /`

### `GitHub.API.Projects`

- `add(_:)`: `POST /`

### `GitHub.API.Repositories`

- `metadata(_:)`: `GET /`
- `content(_:path:)`: `GET /`
- `stargazers(_:)`: `GET /`
- `views(_:per:)`: `GET /`
- `clones(_:per:)`: `GET /`
- `paths(_:)`: `GET /`
- `referrers(_:)`: `GET /`
- `commit(_:reference:)`: `GET /`
- `commits(_:)`: `GET /`
- `range(_:)`: `GET /`
- `authors(_:)`: `POST /`
- `rules(_:branch:)`: `GET /`
- `rulesets(_:parents:)`: `GET /`
- `ruleset(_:id:)`: `GET /`
- `protect(_:_:)`: `POST /`
- `replace(_:ruleset:_:)`: `PUT /`
- `reporting(_:)`: `GET /`
- `report(_:)`: `PUT /`
- `configuration(_:)`: `GET /`
- `update(_:_:)`: `PATCH /`
- `collaborator(_:login:)`: `GET /`
- `invite(_:login:_:)`: `PUT /`
- `remove(_:login:)`: `DELETE /`
- `zipball(_:ref:)`: `GET /`

### `GitHub.API.User.API`

- `profile()`: `GET /`
- `account(_:)`: `GET /`
- `emails()`: `GET /`
- `repositories(_:)`: `GET /`

### `GitHub.API.Webhook`

- `deliver(_:signature:event:)`: `POST /webhook`

### `GitHub.API.Workflows`

- `list(_:)`: `GET /`
- `dispatch(_:workflow:_:)`: `POST /`
- `jobs(_:)`: `GET /`
- `runs(_:)`: `GET /`
- `branch(_:)`: `GET /`
- `summary(_:run:)`: `GET /`
- `rerun(_:run:)`: `POST /`
- `log(_:job:)`: `GET /`
