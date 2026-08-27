# 1. Maak een simpele dataset (Vector)
groeten <- c("Hello", "World", "Met", "R", "In", "Devcontainer")
aantallen <- c(5, 10, 15, 20, 25, 30)

# 2. Combineer het in een Data Frame (tabel)
data <- data.frame(Woord = groeten, Waarde = aantallen)

# 3. Print de data naar de console
print("Hier is je eerste R data-frame:")
print(data)

# 4. Maak direct een ingebouwde grafiek
barplot(data$Waarde, 
        names.arg = data$Woord, 
        col = "skyblue", 
        main = "Mijn Eerste R Grafiek", 
        ylab = "Waardes")

