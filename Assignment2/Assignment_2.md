# Assignment 2: R and HPC

Provide your answers in markdown format, in a document named `Lastname_A2.md`. *Include all code used* (in code boxes). Please explain in detail what your code is doing. When you are done please follow the submission instructions at the end.


## 1. Loaded Dice? (5pt)

You are walking down the street in Roanoke, and bump into an old friend that invites you todo some gambling. The game consists of betting on whether two dice will roll numbers that add more than 7, less than 7, or exactly 7. After losing several times, you wonder whether your friend is using loaded dice.

- **A.** Write an R function that uses simulation to generate the expected distribution of sums of two fair dice (i.e. dice equally likely to land on any face). 
- **B.** Use your function from point A to calculate the probability of the dice adding to exactly 7, less than 7, and more than 7.
- **C.** Your friend has bet that the dice would add to less than 7 three times and won all three. They then bet for exactly seven twice, and again win both times. You, on the other hand, lose every time. Use your function to calculate the probability that your friend's winning streak is due to chance if they were using fair dice.

## 2. Calculating final grades (5pt)

Our class has the following grading scheme. 

| Item         | Percentage |
|--------------|------------|
| Practicals   | 40%        |
| Assignments  | 15%        |
| Peer Grading | 15%        |
| Project      | 30%        |


The final grade can be calculated as 

$$ \text{Grade} = 0.4\overline{P} + 0.15\overline{A} + 0.15\overline{G} + 0.3F_P $$

Where $\overline{P}$ is the average practical grade, $\overline{A}$ is the average assignment grade, $\overline{G}$  is the average peer-grading grade, and $F_P$ the final project grade. The project grade is made up of three components: Picking a topic, worth 5%, a presentation, worth 10%, a final report worth 42.5%, and a final presentation worth another 42.5%. 

The file `2214_Grades_sim.csv` contains a comma-separated table with the grades for a hypothetical group of students taking this class (none of these grades are real, they are a random simulation.)

- **A.** Write an R function that calculates the final grade out of 100 for a single student. 
- **B.** Use a loop to apply this function to the whole table, and create a column for the final grade.
- **C.** Use vectorization to perform the same task as point B. Which way is faster? You can use `system.time()` to measure execution times in R.

Numerical grades out of 100 are converted to letter grades as follows 

|||||||
|-----|-------|-----|-------|----|-------|
|A    |93-100 |	A-  | 90-92 | B+ | 87-89 |
|B    | 83-86 |	B-  | 80-82 | C+ | 77-79 |
|C    | 73-76 |	C-  | 70-72 | D+ | 67-69 |
|D    | 63-66 |	D-  | 60-62 | F  |  0-59 |


- **D.** Write an R function that generates a letter grade from a final grade, and use it to assign letter grades to all students in the class. 

<!---
## 3. Multi-panel plot (4pt)

In this question you will recreate the plot below.

[ADD PLOT] 

 - **A** Install the Stat2Data package, and use the `data()` command to load the `Hawks` dataset. 
 - **B** Do the thing with 
--->
## 3. Parallelize that! (5pt)

Assume you are a researcher interested in snowshoe hare coat color genetics and evolution. You read a paper by Jones et al. ([2020](https://doi.org/10.1086/710022)), who collected genetic data from a large number of hares from several locations in Western North America, and decide you want to take a look at their data. 

The first step to do so is downloading their data, which is archived at the National Center for Biotechnology Information (NCBI), and calculate some quality statistics to see how they look. Because it is a large number of files, this is an ideal task to complete on an HPC cluster. 

- **A** Log into VT's `Tinkercliffs` cluster, and navigate to the folder `/scratch/marquezlab/BIOL2214/`. There you will find two files and one folder:

  * `SampleList.txt` contains a list of NCBI accession numbers for the samples we want to work with. 
  * `download_clean_qc.sh`, which is a script that will download sequence data from NCBI, run a program to filter out low-quality data, and calculate quality control metrics from the cleaned data. The variable `$sample` needs to be set with the NCBI accession number corresponding to the dataset to be downloaded. 
  * `software` includes programs necessary for this exercise. 

**Reminder:** You need to be connected to VT internet to access our HPC clusters. If you are on campus the easiest way to do so is connecting to the eduroam wifi network (VT public wifi won't work). If you are not on campus, you need to [set up VPN access](https://www.nis.vt.edu/ServicePortfolio/Network/RemoteAccess-VPN.html). 

- **B** Create a folder with your name within `/scratch/marquezlab/BIOL2214`, and navigate there. 

- **C** <u>From the folder with your name on it</u>, run the do in the `download_clean_qc.sh` script on each of the 58 accession numbers on `SampleList.txt`. For efficiency, run one job per accession. Request  2 CPUs and 8Gb memory. A loop over all accession numbers will be the easiest way to do this. Once you're done, you should have several files in your directory, namely two `.html`, `.fastq.gz`, and `.zip` files per accession, as well as one folder and one `.log file` per accession. Leave these files in the folder for grading.

**Reminder:** You can loop over elements output by a command by enclosing that command in backticks (\`). For example

```bash
for i in `head -n 10 file.txt`; 
	do [SOMETHING];
done
```	

Will apply the hypothetical [SOMETHING] to the first 10 lines of `file.txt`. 

## 4. Submission instructions (0pt)
Upload your markdown file and any other files to the `Assignments` folder in your GitHub repository. It is not necessary that you upload the output files from problem 3, as long as all the code you used to generate them is in your answer, and the files are in the folder you created on Tinkercliffs. Remember, all code used should be on the markdown file with your answers. 
