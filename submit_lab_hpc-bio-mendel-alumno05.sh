#!/bin/bash
#SBATCH -p hpc-bio-mendel
#SBATCH -D /home/alumno05/lab3-git/lab-git
#SBATCH --ntasks=4

for f in Sample1.fastq Sample2.fastq Sample3.fastq Sample4.fastq; do
  ./file-cut.sh "$f" &
done
wait

for f in Sample1.fastq Sample2.fastq Sample3.fastq Sample4.fastq; do
  mv "${f}.cut" "$f"
done
