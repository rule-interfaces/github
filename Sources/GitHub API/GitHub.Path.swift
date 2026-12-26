extension GitHub.Path {
    public func repos(_ slug: GitHub.API.Repository.Slug) -> GitHub.Path.Repos.Item {
        repos.callAsFunction(slug.owner.underlying, slug.name.underlying)
    }
}
