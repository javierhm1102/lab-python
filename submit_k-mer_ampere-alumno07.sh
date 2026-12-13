#!/bin/bash
#
# Lab 4 - Extra (3.4): ejecuta el notebook kmers-optimizado-alumno07.ipynb en la cola de ampere.
# Compara la versión original (Python puro) con las versiones NumPy y Numba de:
#   - conteo de k-mers en una cadena de ADN de 1.000.000 de bases (k = 6 y k = 10)
#   - matriz de distancias de Hamming entre 1000 secuencias (de 1000 y 3000 bases)
# Los parámetros se pasan por la línea de comandos: SEQ_LEN K N LENGTH
#
#SBATCH -p hpc-bio-ampere
#SBATCH -D /home/alumno07/lab4            # directorio de trabajo en ampere (en ibsen: ~/ampere/lab4)
#SBATCH -J lab4-kmers
#SBATCH --cpus-per-task=1                 # todas las versiones son secuenciales: 1 core
#SBATCH -o %x-%j.out                      # salida: lab4-kmers-<JobID>.out

# Cargo Anaconda, que es donde están numpy, numba e ipython
module load anaconda/2025.06

TIMEFORMAT=$'Tiempo total del notebook: real %3Rs\tuser %3Us\tsys %3Ss'
echo "Máquina: $(hostname) | Job: $SLURM_JOB_ID | $(date)"
python --version

# Ejecución 1: k-mers con k=6  y Hamming con secuencias de 1000 bases
# Ejecución 2: k-mers con k=10 y Hamming con secuencias de 3000 bases
for PARAMS in "1000000 6 1000 1000" "1000000 10 1000 3000"
do
    echo
    echo "=================================================="
    echo " SEQ_LEN K N LENGTH = $PARAMS"
    echo "=================================================="
    time ipython kmers-optimizado-alumno07.ipynb $PARAMS
done

echo
echo "Fin: $(date)"
