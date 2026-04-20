# Unsupervised Learning with R: Hierarchical Clustering on Biological Data

## Overview
This project applies unsupervised learning techniques using hierarchical clustering in R to explore patterns in biological datasets without labeled outcomes. The goal is to identify natural groupings in data using distance-based methods and visualize relationships using dendrograms and scatterplots.

## Tools and Technologies
- R Programming Language
- RStudio
- ggplot2 (visualization)
- dplyr (data manipulation)
- Built-in functions: dist(), hclust(), cutree()

## Datasets
- Fish dataset (guided example)
- Palmer Penguins dataset (independent analysis)

## Methodology

### Fish Dataset (Guided Example)
- Selected numeric features including weight, length, height, and width
- Standardized data to ensure equal scaling across variables
- Computed Euclidean distance matrix using dist()
- Applied hierarchical clustering using hclust()
- Visualized clusters using dendrograms and scatterplots
- Used cutree() to form final clusters

### Palmer Penguins Dataset (Independent Analysis)
- Selected features: bill length, bill depth, flipper length, body mass
- Removed missing values from dataset
- Standardized numeric variables
- Computed distance matrix and performed hierarchical clustering using complete linkage
- Visualized clustering structure using dendrograms
- Divided data into three clusters corresponding to penguin species

## Results
- Hierarchical clustering identified clear natural groupings in both datasets
- Penguin clusters closely matched true species labels (Adelie, Chinstrap, Gentoo)
- Dendrograms effectively visualized hierarchical relationships between observations
- Results showed that biological features strongly influence clustering structure

## Key Takeaways
- Learned full hierarchical clustering workflow using dist(), hclust(), and cutree() in R
- Understood the importance of data standardization in clustering performance
- Gained experience interpreting dendrograms and cluster outputs
- Applied unsupervised learning techniques to real biological datasets

## Challenges
- Initial difficulty with R syntax and function usage
- Handling missing values required careful preprocessing
- Interpreting dendrogram structures required practice

## Skills Demonstrated
- Unsupervised Machine Learning
- Hierarchical Clustering
- Data Cleaning and Preprocessing
- Data Visualization in R
- Biological Data Analysis

