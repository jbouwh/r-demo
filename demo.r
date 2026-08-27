# 1. Create simple dataset (Vector)
greetings <- c("Hello", "World", "With", "R", "In", "Devcontainer")
counts <- c(5, 10, 15, 20, 25, 30)

# 2. Combinene in a Data Frame (table)
data <- data.frame(Word = greetings, Value = counts)

# 3. Print de data to the console
print("Here is your first R data-frame:")
print(data)

# 4. Create graphics directly
barplot(data$Value, 
        names.arg = data$Word, 
        col = "skyblue", 
        main = "My First R Graph", 
        ylab = "Values")

