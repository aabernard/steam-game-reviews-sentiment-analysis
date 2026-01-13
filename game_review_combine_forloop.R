# create an empty data frame to hold all the reviews
game_reviews_188 <- data.frame()

# for loop to loop through each of the 188 file paths
for (file_path in sampled_review_files) {

# read in each individual csv
current_review <- read_csv(file_path, show_col_types = F)

# extract the game_id from the file name, same as the game file subset
file_name <- basename(file_path)
# pull numbers before the underscore, same as the game file subset, this 
# line was debugged by Gemini 2.5 Flash before we learned str_split
game_id_num <- as.integer(strsplit(file_name, "_")[[1]][1])

# add the game_id column to each data frame
current_review <- current_review %>%
    mutate(
          game_id = game_id_num
    )

# combine the current review with the BIG data
game_reviews_188 <- bind_rows(game_reviews_188, current_review)

    }

# see how many game reviews we have in the BIG data 
nrow(game_reviews_188)