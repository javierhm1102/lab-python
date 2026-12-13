#!/bin/bash
#
# Lab 4 - 3.3 c): ejecuta el notebook reduc-operation-alumno07.ipynb en la cola de ampere
# con distintos tamaños de problema, pasando el número de elementos como argumento.
#
#SBATCH -p hpc-bio-ampere
#SBATCH -D /home/alumno07/lab4            # directorio de trabajo en ampere 
#SBATCH -J lab4-python
#SBATCH --cpus-per-task=1                 # 1 core
#SBATCH -o %x-%j.out                      # salida: lab4-python-<JobID>.out

# Cargo el módulo de Anaconda, que es donde están numpy, numba e ipython

module load anaconda/2025.06

TIMEFORMAT=$'Tiempo total del notebook: real %3Rs\tuser %3Us\tsys %3Ss'
echo "Máquina: $(hostname) | Job: $SLURM_JOB_ID | $(date)"
python --version

# Ejecuto el notebook con ipython para 10^7 y 10^8 elementos

for N in 10000000 100000000
do
    echo
    echo "//////////////////////////////////////////////////"
    echo " Ejecutando el notebook con value = $N"
    echo "//////////////////////////////////////////////////"
    time ipython reduc-operation-alumno07.ipynb $N
done

echo
echo "Fin: $(date)"
