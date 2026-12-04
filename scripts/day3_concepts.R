#Risks and Odds

#Counts from the 2x2 table
died_exposed <- 30
alive_exposed <- 70
died_unexposed <- 15
alive_unexposed <- 85
risk_exposed <- died_exposed/(died_exposed + alive_exposed)
risk_unexposed <- died_unexposed/(died_unexposed + alive_unexposed)

rr <- risk_exposed / risk_unexposed
or <- (died_exposed / alive_exposed) / (died_unexposed / alive_unexposed)

rr
or

#Doing it with a matrix test
tab <- matrix(c(30, 70, 15, 85), nrow = 2, byrow = TRUE,
               dimnames = list(Anaemia = c("Yes", "No"),
                               Outcome = c(" Died", "Survived")))
tab
chisq.test(tab)
fisher.test(tab)
