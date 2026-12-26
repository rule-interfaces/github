extension GitHub.API {
    public func repos(_ slug: GitHub.API.Repository.Slug) -> GitHub.Path.Repos.Repo {
        repos(slug.owner.underlying, slug.name.underlying)
    }
}
