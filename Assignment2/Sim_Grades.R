#!/usr/bin/env R

setwd("~/Dropbox/Teaching/ICB/2026/Assignments/A2")

# Practicals
pr <- as.data.frame(matrix(NA, nrow=16, ncol=11))

for(i in 1:11){
pr[,i] <- sample(c(100,0), 16, p=c(0.75, 0.25), rep=T)
}

colnames(pr) <- paste("Practical", 1:11, sep="_")

# Assignments

as <- data.frame(Assignment_1=round(rnorm(16, mean=75, sd=15)), 
	Assignment_2=round(rnorm(16, mean=75, sd=15)))

# Round down grades >100	
as$Assignment_1[as$Assignment_1>100] <- 100
as$Assignment_2[as$Assignment_2>100] <- 100

# Peer Grading

pg <- data.frame(PeerGrading_A1=sample(c(100,0), 16, p=c(0.7, 0.3), rep=T),
	PeerGrading_A2=sample(c(100,0), 16, p=c(0.7, 0.3), rep=T))

## Project

proj <- data.frame(Project_Topic=sample(c(100,0), 16, p=c(0.9, 0.1), rep=T), 
	Project_Proposal_Pres=round(rnorm(16, mean=90, sd=10)),
	Project_Final_Report=round(rnorm(16, mean=75, sd=15)))

proj$Project_Final_Pres=round(jitter(proj$Project_Final_Report, factor=100))

# Round down grades >100	
proj$Project_Proposal_Pres[proj$Project_Proposal_Pres>100] <- 100
proj$Project_Final_Report[proj$Project_Final_Report>100] <- 100
proj$Project_Final_Pres[proj$Project_Final_Pres>100] <- 100

grades <- cbind(Student=1:16, pr, as, pg, proj)
write.csv(grades, "2214_Grades_sim.csv", row.names=F)