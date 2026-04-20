library(ggplot2)
library(dplyr)

# Load dataset
fish <- read.csv("/Users/hermionizouridis/Documents/Nvolve/Fish_Fall2025/Fish.csv")	# replace path on my computer to the file Fish.csv with the path on your computer

# Select numeric features
fish_features <- fish %>% select(Weight, Length1, Length2, Length3, Height, Width)
fish_scaled <- scale(fish_features)

# Distance matrix and clustering
dist_matrix <- dist(fish_scaled)
hc <- hclust(dist_matrix, method = "complete")

# Plot dendrogram
plot(hc, labels = FALSE, main = "Hierarchical Clustering of Fish")

# Cut tree into clusters and highlight
k <- 6	# try different values for k what do you observe?
clusters <- cutree(hc, k = k)
rect.hclust(hc, k = k, border = "red")

# Add cluster assignments
fish$Cluster <- as.factor(clusters)

# Scatterplot visualization
# Try making different scatterplots, and coloring the points by different characteristics. What do you observe?
ggplot(fish, aes(x = Length3, y = Weight, color = Cluster)) +
  geom_point(size = 3, alpha = 0.7) +
  labs(title = "Fish Clusters", color = "Cluster")
ggplot(fish, aes(x = Length3, y = Weight, shape = Cluster, color=as.factor(Species))) +
  geom_point(size = 3, alpha = 0.7) +
  labs(title = "Fish Clusters", shape="Cluster", color = "Species")
  
  ggplot(fish, aes(x = Length1, y = Height, shape = Cluster, color=as.factor(Species))) +
  geom_point(size = 3, alpha = 0.7) +
  labs(title = "Fish Clusters", shape="Cluster", color = "Species")