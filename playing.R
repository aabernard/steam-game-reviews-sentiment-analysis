LoL <- get_sentences(game_reviews_tr$review_en)

gme <- sentiment(game_reviews_tr$review_en)

game_how_many <- game_reviews_tr %>%
  group_by(name) %>%
  count()
