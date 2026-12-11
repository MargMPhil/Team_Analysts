library(librarian) 
shelf(dplyr, gtsummary, ggplot2, xtable)
rawstudydata2<- read.csv("SouthEastRegionClean.csv")
View(rawstudydata2)
head(rawstudydata2)

rawstudydata2$numPhys <- ifelse(rawstudydata2$Physical == "Y", 1, 0)
rawstudydata2$numMent <- ifelse(rawstudydata2$Mental == "Y", 1, 0)
rawstudydata2$numBelief <- ifelse(rawstudydata2$Belief == "Y", 1, 0)
#Fit model
fit0 = glm(rawstudydata2$numBelief~rawstudydata2$numPhys+rawstudydata2$numMent,
            data=rawstudydata2, family="binomial" )
fit0 = glm(rawstudydata2$numBelief~rawstudydata2$numPhys+rawstudydata2$numMent, 
           data=rawstudydata2, family="binomial" )

#Check model fit graphically
p = fit0$fitted.values
p_unconcerned = p[rawstudydata2$numBelief==0 ]
p_concerned = p[rawstudydata2$numBelief==1 ]
par(mfrow=c(2,1))
hist( p_unconcerned, xlim=c(0,1), col="lightgray", breaks=10, main="Healthy" )
hist( p_concerned, xlim=c(0,1), col="lightgray", breaks=10, main="Patients" )
par(mfrow=c(1,1))

#Perform Hosmer-Lemeshow Test for Goodness-of-Fit
!Issue with bins
