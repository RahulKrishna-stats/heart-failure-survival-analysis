#Day 2: tidyverse practice
library(tidyverse) #loading the tidyverse
head(mtcars)
glimpse(mtcars)
summary(mtcars)
write_csv(mtcars, "data/mtcars.csv")
cars_df <- read_csv("data/mtcars.csv")
glimpse(cars_df)

head(mtcars, 3)

mtcars |> head(3) #pipeline, it chain several steps in the order you think of them

mtcars |>
  filter(cyl == 4) |>
  select(mpg, hp)|>
  head(3)

#keep only the columns mpg, cyl and hp and drop the rest
mtcars |> select(mpg, cyl, hp) 

#keep only the rows where cyl equals 4
mtcars |> filter(cyl == 4)

mtcars |> filter(mpg > 25, hp < 100)

mtcars |> filter(cyl == 4 | cyl == 6)

#create a new column called kpl
mtcars |> mutate(kpl = mpg*0.425)

mtcars |> arrange(mpg) #smallest first
mtcars |> arrange(desc(mpg)) #largest first

#collapse the whole data frame into one row containing the mean of mpg
mtcars |> summarise(mean_mpg = mean(mpg))

mtcars |> 
  group_by(cyl) |>
  summarise(
    n = n(),
    mean_mpg = mean(mpg),
    sd_mpg = sd(mpg)
  )

mtcars |> 
  filter(hp > 100) |>
  group_by(cyl) |>
  summarise(mean_mpg = mean(mpg), n=n()) |>
  arrange(desc(mean_mpg))

mtcars |> 
  mutate(am_label = factor(am, levels = c(0,1),
                           labels = c("Automatic", "Manual"))) |>
  count(am_label)

#histogram
ggplot(mtcars, aes(x=mpg)) +
  geom_histogram(bins = 10, fill = "steelblue", colour = "White")+
  labs(title = "Distribution of mpg", x = "Miles per gallon", y = "Count")

#boxplot
ggplot(iris, aes(x = Species, y = Sepal.Length))+
  geom_boxplot() +
  labs(title = "Sepal Lenght of Species", y = "Sepal lenght(cm)")

#barchart
ggplot(mtcars, aes(x= factor(cyl)))+ # factor(cyl) tells R to treat cylinders as categories rather than a continuous number.
  geom_bar()+
  labs(x = "Cylinders", y = "Count")

#scatterplot
ggplot(mtcars, aes(x=hp, y=mpg))+
  geom_point()+
  geom_smooth(method = "lm") #geom_smooth(method = "lm") adds a fitted straight line (linear model) with a confidence band.

#fill = Species inside aes() gives each species its own colour
#alpha = 0.6 makes the bars partly transparent so overlapping groups stay visible.
ggplot(iris, aes(x = Sepal.Width, fill = Species)) +
  geom_histogram(bins = 15, alpha = 0.6, position = "identity")


