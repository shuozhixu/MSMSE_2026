# Multi-principal element alloys

## Foreword

The purpose of this project is to answer three questions:

- What temperature should we use in Monte Carlo (MC) simulations in semi-grand canonical (SGC) ensemble? In other words, how does the selected temperature affect the chemical potential differences among elements?
- What simulation cell size should we use in MC simulations in SGC ensemble? In other words, how does the cell size affect the chemical potential differences among elements?
- What is the relation between the melting point of the medium entropy alloy and those of individual elements?

The first question was also asked by [Brink et al.](https://doi.org/10.1103/PhysRevB.94.224203) who wrote, for a CoCuFeNi system,

"We performed this investigation at 800 K because this makes it easier to find a miscible alloy: The _TS_ term due to chemical disorder dominates the thermodynamics of the system. This is a reasonable facsimile of the experimental synthesis, which often starts from the melt. If this alloy, and HEAs in general, are still miscible at lower temperatures –– or if they are simply kinetically trapped during quenching –– is an important unsolved question which lies beyond the scope of this work."

Please read the following journal articles to understand the melting point calculation and the MC simulations.

- Subah Mubassira, Wu-Rong Jian, Shuozhi Xu, [Effects of chemical short‑range order and temperature on basic structure parameters and stacking fault energies in multi‑principal element alloys](https://doi.org/10.3390/modelling5010019), Modelling 5 (2024) 352--366
- Shuozhi Xu, Wu-Rong Jian, Irene J. Beyerlein, [Ideal simple shear strengths of two HfNbTaTi-based quinary refractory multi-principal element alloys](http://dx.doi.org/10.1063/5.0116898), APL Mater. 10 (2022) 111107
- Wu-Rong Jian, Zhuocheng Xie, Shuozhi Xu, Yanqing Su, Xiaohu Yao, Irene J. Beyerlein, [Effects of lattice distortion and chemical short-range order on the mechanisms of deformation in medium entropy alloy CoCrNi](http://dx.doi.org/10.1016/j.actamat.2020.08.044), Acta Mater. 199 (2020) 352--369
- Daniel Utt, Alexander Stukowski, Karsten Albe, [Grain boundary structure and mobility in high-entropy alloys: A comparative molecular dynamics study on a Σ11 symmetrical tilt grain boundary in face-centered cubic CuNiCoFe](https://doi.org/10.1016/j.actamat.2019.12.031), Acta Mater. 186 (2020) 11--19
- Saeed Zare Chavoshi, Shuozhi Xu, Saurav Goel, [Addressing the discrepancy of finding equilibrium melting point of silicon using MD simulations](http://dx.doi.org/10.1098/rspa.2017.0084), Proc. R. Soc. A 473 (2017) 20170084

## LAMMPS

LAMMPS on [OSCER](http://www.ou.edu/oscer.html) likely does not come with many packages. To finish this project, at least two packages are needed:

- MANYBODY package. This is to use the manybody potential such as the embedded-atom method potential.
- MC package. This is to generate materials with chemical short-range order at a given temperature. [This paper](http://dx.doi.org/10.1103/PhysRevB.85.184203) and [this paper](https://doi.org/10.1103/PhysRevB.86.134204) should be cited if one uses this package.

To build LAMMPS with these two packages, please refer to [another project](https://github.com/shuozhixu/Modelling_2024).

Note: if you use sbatch files from [LAMMPSatOU](https://github.com/ANSHURAJ11/LAMMPSatOU), you may need to change the walltime (default: 12 hours) and/or number of cores (default: 16). For this project, I recommend

	#SBATCH --time=200:00:00
	#SBATCH --ntasks=64

Three MPEAs, in face-centered cubic (FCC), body-centered cubic (BCC), and hexagonal close-packed (HCP) lattices, respectively, will be considered.

## MC simulation

### FCC CoCrNi

Run MC simulations in SGC ensemble using `lmp_sgc.in` and `CoCrNi.lammps.eam`. The first file can be found in `CoCrNi/csro` in this GitHub repository while the second file can be found in [another GitHub repository](https://github.com/shuozhixu/Modelling_2024).

Then determine the two chemical energy differences you provide in lines 10 and 11 of `lmp_sgc.in` that would lead to an equal-molar CoCrNi.

#### Temperature effect

The default temperature is 1500 K, set in line 2 of `lmp_sgc.in`. Change it to another temperature and recalibrate the two chemical energy differences. How do they change with the temperature? Should the temperature be sufficiently high for the two chemical energy differences to converge? If yes, how high should the temperature be? For example, half the melting point?

#### Cell size effect

The default cell size is 20, set in line 3 of `lmp_sgc.in`. Change it to another size and recalibrate the two chemical energy differences. How do they change with the size?

### BCC MoNbTa

Run MC simulations in SGC ensemble using `lmp_sgc.in` and `CrMoNbTaVW_Xu2022.eam.alloy`. The first file can be found in `MoNbTa/csro/` in this GitHub repository. The second file can be found in [another GitHub repository](https://github.com/shuozhixu/CMS_2022).

Then determine the two chemical energy differences you provide in lines 10 and 11 of `lmp_sgc.in` that would lead to an equal-molar MoNbTa.

Follow the procedures above to assess the temperature and cell size effects.

### HCP HfTiZr

Run MC simulations in SGC ensemble using `lmp_sgc.in` and `HfNbTaTiZr_Xu2022.eam.alloy`. The first file can be found in the directory `HfTiZr/csro/` in this GitHub repository, while the second in [another GitHub repository](https://github.com/shuozhixu/APLmater_2022).

Then determine the two chemical energy differences you provide in lines 10 and 11 of `lmp_sgc.in` that would lead to an equal-molar HfTiZr.

Follow the procedures above to assess the temperature and cell size effects.

## Melting point

Here, the melting point of a material is calculated using the [liquid-solid coexistence method](https://doi.org/10.1063/5.0101548). The input file `lmp_mp.in` can be found in the directory `melting_point/` in this GitHub repository. Value of `liquidt`, set in line 6, may be lowered if a material is found to be break up during a simulation.

### FCC CoCrNi

Data files for the two alloys are from [this paper](http://dx.doi.org/10.1016/j.actamat.2020.08.044).

#### Random CoCrNi

Run the simulation with files `lmp_mp.in`, `data.CoCrNi_gsfe_random`, and `CoCrNi.lammps.eam`. The  first two files can be in the directory `CoCrNi/` in this GitHub repository.

Once it is finished, you will find a file `avePE.out`. Plot its 2nd and 4th column as the _x_ and _y_ axes, respectively. It should look like one of the curves in Figure 2(b) of [this paper](http://dx.doi.org/10.1098/rspa.2017.0084).

In line 7 of `lmp_mp.in`, the trial melting point is set as 1200 K.

- If 1200 K is lower than the actual melting point, the curve you plot will decrease. Then increase the last number in line 7 and rerun the simulation.
- If 1200 K is higher than the actual melting point, the curve you plot will increase. Then decrease the last number in line 7 and rerun the simulation.

Repeat the steps above until you find the actual melting point, which should lead to a curve that neither increases nor decreases.

Note:

- The trial melting point cannot be equal to or higher than `liquidt`.
- Save the data for each curve because eventually you will need to plot multiple curves like those in Figure 2(b) of [this paper](http://dx.doi.org/10.1098/rspa.2017.0084).

#### CoCrNi with CSRO

Follow the procedures above, except that

- Use the data file `data.CoCrNi_gsfe_350K` instead
- Change the word `random` to `350K` in line 18 of the file `lmp_mp.in`

Note: the CSRO structure was annealed at 350 K.

#### Pure metals

Run the atomsk script, `atomsk_Ni.sh`, which can be found in `CoCrNi/pure_metals/` in this GitHub repository, to build a Ni structure named `data.Ni`, by

	sh atomsk_Ni.sh

Then use the data file and the same potential file to calculate its melting point.

Then follow the same procedure to calculate the melting points of Co and Cr. Use `atomsk_Co.sh` and `atomsk_Cr.sh`.

In each case, remember to modify `lmp_mp.in` accordingly.

Note: In pure metals, Co has an HCP lattice while Cr has a BCC lattice, and so the two `atomsk_*.sh` files build corresponding lattices. However, Co and Cr take the FCC lattice in CoCrNi. We then use `atomsk_Co_FCC.sh` and `atomsk_Cr_FCC.sh` to generate data files `data.Co_FCC` and `data.Cr_FCC`, respectively, and recalculate the melting points. Finally, for the same metal, we take the average melting points of the two lattices as the melting point of this metal.

### BCC MoNbTa

Data files for the two alloys are from [this paper](https://doi.org/10.3390/modelling5010019).

#### Random MoNbTa

Run the simulations with files `lmp_mp.in`, `data.MoNbTa_random`, and `CrMoNbTaVW_Xu2022.eam.alloy` to calculate its melting point. The second file can be found in the directory `MoNbTa/` in this GitHub repository.

Make the following two changes in the file `lmp_mp.in`:

- line 18. Use the correct data file name
- line 24. Change it to `pair_coeff * * CrMoNbTaVW_Xu2022.eam.alloy Mo Nb Ta`

#### MoNbTa with CSRO

Use files `lmp_mp.in`, `data.MoNbTa_CSRO`, and `CrMoNbTaVW_Xu2022.eam.alloy` to calculate its melting point.

Remember to modify `lmp_mp.in` accordingly.

Note: the CSRO structure was annealed at 300 K.

#### Pure metals

Run the atomsk script, `atomsk_Mo.sh`, which can be found in `MoNbTa/pure_metals/` in this GitHub repository, to build a Mo structure named `data.Mo`, by

	sh atomsk_Mo.sh

Then use the data file and the same potential file to calculate its melting point.

Follow the same procedure to calculate the melting points of Nb and Ta. Use `atomsk_Nb.sh` and `atomsk_Ta.sh`.

In each case, modify `lmp_mp.in` accordingly.

### HCP HfTiZr

All data files will be newly generated below.

#### Random HfTiZr

Run the atomsk script, `atomsk_HfTiZr.sh`, which can be found in `HfTiZr/random/` in this GitHub repository, to build a random HfTiZr structure named `data.HfTiZr_random`.

Then use files `lmp_mp.in`, `data.HfTiZr_random`, and `HfNbTaTiZr_Xu2022.eam.alloy` to calculate its melting point.

Remember to modify `lmp_mp.in` accordingly.

#### HfTiZr with CSRO

Use files `lmp_mp.in`, `data.HfTiZr_CSRO`, and `HfNbTaTiZr_Xu2022.eam.alloy` to calculate its melting point.

Remember to modify the first file `lmp_mp.in` accordingly.

The second file can be generated after running a hybrid MD/MC simulation using `lmp_vcsgc.in`, `data.Hf`, and `HfNbTaTiZr_Xu2022.eam.alloy`. The first file is in `HfTiZr/csro/` in this GitHub repository while the second one can be obtained by running `sh atomsk_Hf.sh`, see below. Following the procedures mentioned in the [previous project](https://github.com/shuozhixu/Modelling_2024) for MoNbTa with CSRO.

Note: the CSRO structure was annealed at 300 K.

#### Pure metals

Run the atomsk script, `atomsk_Hf.sh`, which can be found in `HfTiZr/pure_metals/` in this GitHub repository, to build a structure named `data.Hf`, by

	sh atomsk_Hf.sh

Then use the data file and the same potential file to calculate its melting point.

Follow the same procedure to calculate the melting points of Ti and Zr. Use `atomsk_Ti.sh` and `atomsk_Zr.sh`.

In each case, modify `lmp_mp.in` accordingly.

## References

If you use any files from this GitHub repository, please cite

- Wu-Rong Jian, Zhuocheng Xie, Shuozhi Xu, Yanqing Su, Xiaohu Yao, Irene J. Beyerlein, [Effects of lattice distortion and chemical short-range order on the mechanisms of deformation in medium entropy alloy CoCrNi](http://dx.doi.org/10.1016/j.actamat.2020.08.044), Acta Mater. 199 (2020) 352--369
- Saeed Zare Chavoshi, Shuozhi Xu, Saurav Goel, [Addressing the discrepancy of finding equilibrium melting point of silicon using MD simulations](http://dx.doi.org/10.1098/rspa.2017.0084), Proc. R. Soc. A 473 (2017) 20170084
