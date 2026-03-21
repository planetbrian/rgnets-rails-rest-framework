# for this app, only have the five routes specified
Rails.application.routes.draw do
    resources :posts, only: %i[index show create update destroy]
end