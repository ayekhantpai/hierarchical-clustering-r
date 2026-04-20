# Load necessary packages
library(palmerpenguins)  # penguin dataset
library(ggplot2)         # for visualization
library(dplyr)           # for data manipulation

data("penguins")

#head(penguins) 

#clean data
penguins_clean <- penguins %>% na.omit()
penguins_features <- penguins_clean %>% select(bill_length_mm, bill_depth_mm, flipper_length_mm, body_mass_g)
penguins_scaled <- scale(penguins_features)

#head(penguins_features)

# Distance matrix and clustering
dist_matrix <- dist(penguins_scaled) #distance between each pair of penguins
hc <- hclust(dist_matrix, method = "complete")

plot(hc, labels = FALSE, main = "Hierarchical Clustering of Penguins")

names(penguins_clean) #see the variables

k <- 3
clusters <- cutree(hc, k = k)
rect.hclust(hc, k = k, border = "blue")

penguins_clean$Cluster <- as.factor(clusters)

ggplot(penguins_clean, aes(x = flipper_length_mm, y = body_mass_g, color = Cluster)) +
  geom_point(size = 3, alpha = 0.7) +
  labs(title = "Penguin Clusters", color = "Cluster")

ggplot(penguins_clean, aes(x = flipper_length_mm, y = body_mass_g, shape = Cluster, color=as.factor(species))) +
  geom_point(size = 3, alpha = 0.7) +
  labs(title = "Penguin Clusters", shape="Cluster", color = "Species")

#better choice for dividing
ggplot(penguins_clean, aes(x = bill_length_mm, y = bill_depth_mm, shape = Cluster, color=as.factor(species))) +
  geom_point(size = 3, alpha = 0.7) +
  labs(title = "Penguin Clusters", shape="Cluster", color = "Species")
  
  
