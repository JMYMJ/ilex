#install.packages("dendRoAnalyst")
library(dendRoAnalyst)
#dm_raw <- read.dendrometer("site01_rapajinka_raw.xlsx")
#dm_mini <- read.dendrometer("site01_rapajinka.xlsx")
dm_raw <- read.dendrometer("site04_corkova_uvala_raw.xlsx")
dm_mini <- read.dendrometer("site04_corkova_uvala.xlsx")



dm_jf_auto <- jump.locator(
        df=dm_raw,
        detection_method = "auto") 

dm_jf <- jump.locator(
        df = dm_raw,
        detection_method = "manual",
        manual_threshold = 1
)


dm_jf_aggr <- jump.locator( #being more aggressive
        df = dm_raw,
        detection_method = "manual",
        manual_threshold = 0.8  #trying to catch smaller shifts
)

dm_jf_over <- jump.locator( #being more aggressive
        df = dm_raw,
        detection_method = "manual",
        manual_threshold = 0.6  #trying to catch smaller shifts
)

library(dplyr)
library(tidyr)
library(ggplot2)


dm_jf %>%
        select(c(1, 2, 4, 6, 8,10,12,14,16,18,20)) %>%
        pivot_longer(-TIME, names_to = "sensor", values_to = "increment",
                     values_drop_na = TRUE) %>%
        ggplot(aes(TIME, increment, colour = sensor)) +
        geom_line() +
        labs(x = "Time", y = "Increment [mm]", colour = NULL) +
        theme_bw()

dm_jf_auto %>%
        select(c(1, 2, 4, 6, 8,10,12,14,16,18,20)) %>%
        pivot_longer(-TIME, names_to = "sensor", values_to = "increment",
                     values_drop_na = TRUE) %>%
        ggplot(aes(TIME, increment, colour = sensor)) +
        geom_line() +
        labs(x = "Time", y = "Increment [mm]", colour = NULL) +
        theme_bw()


dm_jf_aggr %>%
        select(c(1, 2, 4, 6, 8,10,12,14,16,18,20)) %>%
        pivot_longer(-TIME, names_to = "sensor", values_to = "increment",
                     values_drop_na = TRUE) %>%
        ggplot(aes(TIME, increment, colour = sensor)) +
        geom_line() +
        labs(x = "Time", y = "Increment [mm]", colour = NULL) +
        theme_bw()

dm_jf_over %>%
        select(c(1, 2, 4, 6, 8,10,12,14,16,18,20)) %>%
        pivot_longer(-TIME, names_to = "sensor", values_to = "increment",
                     values_drop_na = TRUE) %>%
        ggplot(aes(TIME, increment, colour = sensor)) +
        geom_line() +
        labs(x = "Time", y = "Increment [mm]", colour = NULL) +
        theme_bw()

dm_mini %>%
        select(c(1, 2, 4, 6, 8,10,12,14,16,18,20)) %>%
        pivot_longer(-Time, names_to = "sensor", values_to = "increment",
                     values_drop_na = TRUE) %>%
        ggplot(aes(Time, increment, colour = sensor)) +
        geom_line() +
        labs(x = "Time", y = "Increment [mm]", colour = NULL) +
        theme_bw()


