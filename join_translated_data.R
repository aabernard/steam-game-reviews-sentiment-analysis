library(tidyverse)

# import translated and labeled data
short_reviews <- read_csv("short_reviews_translated.csv")
long_reviews <- read_csv("223_long.csv")
all_reviews_labeled <- read_csv("reviews_labeled.csv")

# join short reviews and long reviews together
game_reviews_translated_1 <- bind_rows(short_reviews, long_reviews)

# denote metadata
metadata <- c("game_id", "name", "positive", "negative", "total_reviews", "release_date", "genres", "game_type", "publisher", "developer", "recommend", "early_access", "early_access_review")

# join new translated data with data containing english reviews
data_to_add <- game_reviews_translated_1 %>%
  select(user, playtime, post_date, review_en, length) # made data_to_add to avoid x. and y. duplicates in columns

all_game_reviews <- all_reviews_labeled %>%
  left_join(
    data_to_add,
    by = c("user", "playtime", "post_date")
  ) 

# tidy the data
all_game_reviews <- all_game_reviews %>%
  mutate(
    early_access = ifelse(is.na(early_access_review), "No", "Yes")
  ) %>%
  select(-"...1") %>%
  relocate(all_of(metadata), .before = user) %>%
  relocate(language, .after = review) %>%
  relocate(length, .after = language) %>%
  relocate(review_en, .after = length) %>%
  mutate(
    review_for_analysis = ifelse(!is.na(review_en), review_en, review),
    review_for_analysis = str_remove_all(review_for_analysis, "[^[:alnum:][:punct:] ]")
  ) 

write_csv(all_game_reviews, "translated_and_english.csv")
