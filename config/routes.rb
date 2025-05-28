Rails.application.routes.draw do
  root "articles#index"

  resources :articles do
    resources :comments
  end
end
# This code defines the routes for a Rails application, setting the root path to the index action of the ArticlesController.
# It also sets up RESTful routes for articles and nested routes for comments within articles.
# The `resources :articles` line generates standard RESTful routes for the articles resource, such as index, show, new, create, edit, update, and destroy.
# The nested `resources :comments` line allows for comments to be associated with specific articles, generating routes like `article_comments_path`.
# This structure supports a blog application where users can view articles and their associated comments.
# The `root "articles#index"` line sets the root URL of the application to the index action of the ArticlesController, which typically displays a list of articles.
# This setup is common in Rails applications to provide a clean and organized way to manage resources and their relationships.
