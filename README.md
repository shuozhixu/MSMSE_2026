# Medium entropy alloys

## Foreword

In the literature, there are mainly two ways to build the chemical short-range order (CSRO) structures:

- In the first method, a hybrid molecular dynamics (MD) / Monte Carlo (MC) simulation in semi-grand canonical (SGC) ensemble is first conducted to calculate the chemical potential differences among elements; then a hydrid MD/MC simulation in variance constrained semi-grand canonical ensemble (VC-SGC) is conducted to yield the CSRO structure. This method was used by [Jian et al.](http://dx.doi.org/10.1016/j.actamat.2020.08.044) and [Xu et al.](http://dx.doi.org/10.1063/5.0116898), among others.
- In the second method, a hybrid MD/MC simulation in NPT ensemble is conducted until the system energy converges. [Li et al.](https://doi.org/10.1038/s41524-020-0339-0) and [Zheng et al.](https://doi.org/10.1038/s41524-023-01046-z), among others, attempted one MC swap after each MD step, while [Antillon et al.](https://doi.org/10.1016/j.actamat.2020.02.041), [Huang et al.](https://doi.org/10.1016/j.matdes.2021.109560), and [Chen et al.](https://doi.org/10.1038/s41467-021-25264-5), among others, attempted multiple MC steps every multiple MD steps.

[Please read dozens of papers and answer this: are these the only two ways?]

According to [Chu et al.](https://doi.org/10.1016/j.actamat.2023.119385), the two methods yield similar Warren-Cowley (WC) parameters. The second method is more accurate, but it takes a long time for the energy to converge. The first method is much faster, but identifying the chemical potential differences can be tricky. Indeed, there are generally two methods to identify the chemical potential differences: one being a trial-and-error method used by [Jian et al.](http://dx.doi.org/10.1016/j.actamat.2020.08.044), while the other based on Widom's potential distribution theorem, developed by [Sindzingre et al.](https://doi.org/10.1016/0009-2614(87)87294-9) and described in details in Appendix A of [Antillon and Ghazisaeidi](https://doi.org/10.1103/PhysRevE.101.063306).

The purpose of this project is to answer three questions:

- How does the selected temperature and/or the cell size in SGC ensemble affect the chemical potential differences?
- If we were to generate the CSRO structure at 300 K in VC-SGC ensemble, which chemical potential differences should we use? For example, should we use the chemical potential differences obtained at 300 K or 1500 K in SGC ensemble?
	- [Chu et al.](https://doi.org/10.1016/j.actamat.2023.119385) used the chemical potential differences obtained at 300 K
	- [Xu et al.](http://dx.doi.org/10.1063/5.0116898) used the chemical potential differences obtained at 1500 K
	- Which one is better? We may compare both WC parameters results with those from the second method.
- What is the relation between the melting point of the medium entropy alloy (MEA) and those of individual elements?

The first question, regarding the temperature, was also asked by [Brink et al.](https://doi.org/10.1103/PhysRevB.94.224203) who wrote, for a CoCuFeNi system,

"We performed this investigation at 800 K because this makes it easier to find a miscible alloy: The _TS_ term due to chemical disorder dominates the thermodynamics of the system. This is a reasonable facsimile of the experimental synthesis, which often starts from the melt. If this alloy, and HEAs in general, are still miscible at lower temperatures –– or if they are simply kinetically trapped during quenching –– is an important unsolved question which lies beyond the scope of this work."

For the second question, we can compare the WC parameters obtained through each set of chemical potential differences (which are used in the first method) with those obtained through the second method.

Please read the following journal articles to understand the melting point calculation and the CSRO generation methods.

- Subah Mubassira, Wu-Rong Jian, Shuozhi Xu, [Effects of chemical short‑range order and temperature on basic structure parameters and stacking fault energies in multi‑principal element alloys](https://doi.org/10.3390/modelling5010019), Modelling 5 (2024) 352--366
- Shuozhi Xu, Wu-Rong Jian, Irene J. Beyerlein, [Ideal simple shear strengths of two HfNbTaTi-based quinary refractory multi-principal element alloys](http://dx.doi.org/10.1063/5.0116898), APL Mater. 10 (2022) 111107
- Kevin Chu, Edwin Antillon, Colin Stewart, Keith Knipling, Patrick Callahan, Sanne Wu, David Rowenhorst, David L. McDowell, [Investigation of chemical short range order strengthening in a model Fe–12Ni–18Cr (at.%) stainless steel alloy: A modeling and experimental study](https://doi.org/10.1016/j.actamat.2023.119385), Acta Mater. 261 (2023) 119385
- Wu-Rong Jian, Zhuocheng Xie, Shuozhi Xu, Yanqing Su, Xiaohu Yao, Irene J. Beyerlein, [Effects of lattice distortion and chemical short-range order on the mechanisms of deformation in medium entropy alloy CoCrNi](http://dx.doi.org/10.1016/j.actamat.2020.08.044), Acta Mater. 199 (2020) 352--369
- Saeed Zare Chavoshi, Shuozhi Xu, Saurav Goel, [Addressing the discrepancy of finding equilibrium melting point of silicon using MD simulations](http://dx.doi.org/10.1098/rspa.2017.0084), Proc. R. Soc. A 473 (2017) 20170084

## LAMMPS

LAMMPS on [OSCER](http://www.ou.edu/oscer.html) likely does not come with many packages. To finish this project, at least two packages are needed:

- MANYBODY package. This is to use the manybody potential such as the embedded-atom method potential.
- MC package. This is to generate materials with chemical short-range order at a given temperature. [This paper](http://dx.doi.org/10.1103/PhysRevB.85.184203) and [this paper](https://doi.org/10.1103/PhysRevB.86.134204) should be cited if one uses this package.

To build LAMMPS with these two packages, please refer to [another project](https://github.com/shuozhixu/Modelling_2024).

Note: if we use sbatch files from [LAMMPSatOU](https://github.com/ANSHURAJ11/LAMMPSatOU), we may need to change the walltime (default: 12 hours) and/or number of cores (default: 16). For this project, I recommend

	#SBATCH --time=200:00:00
	#SBATCH --ntasks=64

Three MEAs, in face-centered cubic (FCC), body-centered cubic (BCC), and hexagonal close-packed (HCP) lattices, respectively, will be considered.

## The first method

### FCC CoCrNi

Run hybrid MD/MC simulations in SGC ensemble using `lmp_sgc.in` and `CoCrNi.lammps.eam`. The first file can be found in the `CoCrNi/csro/` directory in this GitHub repository while the second file can be found in [another GitHub repository](https://github.com/shuozhixu/Modelling_2024).

Then determine the two chemical energy differences we provide in lines 10 and 11 of `lmp_sgc.in` that would lead to an equal-molar CoCrNi.

#### Effect of temperature on chemical potential differences in SGC ensemble

The default temperature is 1500 K, set in line 2 of `lmp_sgc.in`. Change it to another temperature and recalibrate the two chemical energy differences. How do they change with the temperature? Should the temperature be sufficiently high for the two chemical energy differences to converge? If yes, how high should the temperature be? For example, half the melting point?

#### Effect of cell size on chemical potential differences in SGC ensemble

The default cell size is 10, set in line 3 of `lmp_sgc.in`. Change it to another size and recalibrate the two chemical energy differences. How do they change with the size?

#### Effect of chemical potential differences on WC parameters in VC-SGC ensemble

Run hybrid MD/MC simulations in VC-SGC ensemble using `lmp_vcsgc.in`, `data.Co`, and `CoCrNi.lammps.eam`. The first file can be found in the `CoCrNi/csro/` directory in this GitHub repository. For the second file, we first run `atomsk_Co.sh` in the `CoCrNi/pure_metals/` directory in this GitHub repository to generate a new file `data.Co`. Then we modify the file `data.Co`:

- Line 4. Change the first number `1` to `3`
- Line 12 contains the atomic atomic mass (also known as atomic weight) of Co. Add two lines after it, i.e.,

		Masses
		
		1   58.933    # Co
		2   51.996    # Cr
		3   58.693    # Ni
		
		Atoms # atomic

Another file we may need to modify is `lmp_vcsgc.in`. In line 68, the default cutoff distance for the coordination number calculation is 3 &#8491;. For pure metals, the cutoff distance can be any number between the first nearest neighbor (1NN) distance and the second nearest neighbor (2NN) distance. For alloys, however, the cutoff distance is better taken as the mean value between the 1NN distance and the 2NN distance. Let's denote this cutoff distance as _d_<sub>nn</sub>. At this point, we don't know what the 1NN and 2NN distances are for the CSRO structure. However, we could use those distances for the random structure because CSRO does not significantly affect the lattice parameter.

It follows that we provide different sets of chemical energy differences calculated in the "Temperature effect" section to the `lmp_vcsgc.in` file to generate different CSRO structures and `cn.out` files.

It is also interesting to see how different sets of chemical energy differences affect the acceptance rate in the MC simulation. For that, we can open the log file and find the first block of data. Then the acceptance rate can be calculated by summing up all `f_mc[1]` between step _N_<sub>1</sub> and step _N_<sub>2</sub> and divide it by the sum of all `f_mc[1]` and `f_mc[2]` between step _N_<sub>1</sub> and step _N_<sub>2</sub>, i.e.,

$\sum$ f_mc[1] / $\sum$ (f_mc[1] + f_mc[2])

where _N_<sub>1</sub> = 0 and _N_<sub>2</sub> = 3000, or _N_<sub>1</sub> = 1197000 and _N_<sub>2</sub> = 1200000.

The hypothesis is that the closer the chemical energy differences are to the correct ones, the acceptance rate is higher, even though different chemical energy differences might yield the same (or very similar) CSRO.

To calculate their WC parameters, build a new directory named `WCP` and move two files there: `cn.out` and `csro.sh`. The second file can be found in the `wc/` directory in this GitHub repository.

Open `cn.out` and go to the first line where the third value peaks. Then in the next few lines, the third value decreases to zero while the fourth value reaches a constant. Look at the range of the second value of each line for which the third value is zero. Make sure that _d_<sub>NN</sub> identified earlier falls into that range. If yes, edit line 13 of `csro.sh` and change `3.0` to _d_<sub>NN</sub>. If not, use an appropriate _d_<sub>NN</sub> in the file `lmp_vcsgc.in` and rerun the hybrid MD/MC simulation in the VC-SGC ensemble. In any case, the same _d_<sub>NN</sub> should be used in the file `lmp_vcsgc.in` and the file `csro.sh`.

Once all is good, run

	sh csro.sh
	
Then we will find a file named `csro.a1.dat`, which is what we need. The 2nd to 7th numbers in that file are &alpha;\_AA, &alpha;\_AB, &alpha;\_AC, &alpha;\_BB, &alpha;\_BC, and &alpha;\_CC, respectively. These are WC parameters. Since the MEA is CoCrNi, A, B, and C are Ni, Co, and Cr, respectively. Note that the WC parameters are calculated within the 1NN shell, which effectively equals the sphere within the 1NN distance. If we were to account for the 2NN (or higher) WC parameters, a shell, instead of a sphere, should be used.

### BCC MoNbTa

First, run hybrid MD/MC simulations in SGC ensemble using `lmp_sgc.in` and `CrMoNbTaVW_Xu2022.eam.alloy`. The first file can be found in the `MoNbTa/csro/` directory in this GitHub repository. The second file can be found in [another GitHub repository](https://github.com/shuozhixu/CMS_2022).

Then determine the two chemical energy differences we provide in lines 10 and 11 of `lmp_sgc.in` that would lead to an equal-molar MoNbTa, as a function of temperature and cell size.

Second, run hybrid MD/MC simulations in VC-SGC ensemble using `lmp_vcsgc.in`, `data.Mo`, and `CrMoNbTaVW_Xu2022.eam.alloy`. The first file can be found in the `MoNbTa/csro/` in this GitHub repository. For the second file, we first run `atomsk_Mo.sh` in the `MoNbTa/pure_metals/` directory in this GitHub repository to generate a new file `data.Mo`. Then we modify the file `data.Mo` following [another GitHub repository](https://github.com/shuozhixu/Modelling_2024).

Then we determine the effect of chemical potential differences on WC parameters.

### HCP HfTiZr

First, run bybrid MD/MC simulations in SGC ensemble using `lmp_sgc.in` and `HfNbTaTiZr_Xu2022.eam.alloy`. The first file can be found in the directory `HfTiZr/csro/` in this GitHub repository, while the second in [another GitHub repository](https://github.com/shuozhixu/APLmater_2022).

Then determine the two chemical energy differences we provide in lines 10 and 11 of `lmp_sgc.in` that would lead to an equal-molar HfTiZr, as a function of temperature and cell size.

Second, run hybrid MD/MC simulations in VC-SGC ensemble using `lmp_vcsgc.in`, `data.Hf`, and `HfNbTaTiZr_Xu2022.eam.alloy`. The first file can be found in the `HfTiZr/csro/` directory in this GitHub repository. For the second file, we first run `atomsk_Hf.sh` in the `HfTiZr/pure_metals/` directory in this GitHub repository to generate a new file `data.Hf`. Then we modify the file `data.Hf`:

- Line 4. Change the first number `1` to `3`
- Line 12 contains the atomic atomic mass (also known as atomic weight) of Hf. Add two lines after it, i.e.,

		Masses
		
		1   178.49    # Hf
		2   47.867    # Ti
		3   91.224    # Zr
		
		Atoms # atomic

Then we determine the effect of chemical potential differences on WC parameters.

## The second method

Similar to the first method, in each alloy, we need to make sure that the cutoff distance in line 42 of `lmp_mcnpt.in` is correct.

### CoCrNi

Run a hybrid MD/MC simulation in NPT ensemble using `lmp_mcnpt.in`, `data.CoCrNi_gsfe_random`, and `CoCrNi.lammps.eam`. The first file can be found in the `CoCrNi/csro/` directory, while the second in the `CoCrNi/random/` directory, both in this GitHub repository.

The simulation will generate two files: `data.CoCrNi_CSRO` and `cn.out`. Use the second file to calculate the WC parameters. Also use the log file to plot the evolution of `pe` with respect to steps.

### MoNbTa

Run a hybrid MD/MC simulation in NPT ensemble using `lmp_mcnpt.in`, `data.MoNbTa_random`, and `CrMoNbTaVW_Xu2022.eam.alloy`. The first file can be found in the `MoNbTa/csro/` directory, while the second in the `MoNbTa/random/`, both in this GitHub repository.

The simulation will generate two files: `data.MoNbTa_CSRO` and `cn.out`. Use the second file to calculate the WC parameters. Also use the log file to plot the evolution of `pe` with respect to steps.

### HfTiZr

Run a hybrid MD/MC simulation in NPT ensemble using `lmp_mcnpt.in`, `data.HfTiZr_random`, and `HfNbTaTiZr_Xu2022.eam.alloy`. The first file can be found in the `HfTiZr/csro/` directory, while the second can be generated by `atomsk_HfTiZr.sh` in the `HfTiZr/random/` directory, both in this GitHub repository.

The simulation will generate two files: `data.HfTiZr_CSRO` and `cn.out`. Use the second file to calculate the WC parameters. Also use the log file to plot the evolution of `pe` with respect to steps.

## Melting point

Here, the melting point of a material is calculated using the [liquid-solid coexistence method](https://doi.org/10.1063/5.0101548). The input file `lmp_mp.in` can be found in the directory `melting_point/` in this GitHub repository. Value of `liquidt`, set in line 6, may be lowered if a material is found to be break up during a simulation.

### FCC CoCrNi

Data files for random CoCrNi and CSRO CoCrNi built by the first method are from [this paper](http://dx.doi.org/10.1016/j.actamat.2020.08.044).

#### Random CoCrNi

Run the simulation with files `lmp_mp.in`, `data.CoCrNi_gsfe_random`, and `CoCrNi.lammps.eam`. The first two files can be in the directory `CoCrNi/` in this GitHub repository.

Once it is finished, we will find a file `avePE.out`. Plot its 2nd and 4th column as the _x_ and _y_ axes, respectively. It should look like one of the curves in Figure 2(b) of [this paper](http://dx.doi.org/10.1098/rspa.2017.0084).

In line 7 of `lmp_mp.in`, the trial melting point is set as 1200 K.

- If 1200 K is lower than the actual melting point, the curve we plot will decrease. Then increase the last number in line 7 and rerun the simulation.
- If 1200 K is higher than the actual melting point, the curve we plot will increase. Then decrease the last number in line 7 and rerun the simulation.

Repeat the steps above until we find the actual melting point, which should lead to a curve that neither increases nor decreases.

Note:

- The trial melting point cannot be equal to or higher than `liquidt`.
- Save the data for each curve because eventually we will need to plot multiple curves like those in Figure 2(b) of [this paper](http://dx.doi.org/10.1098/rspa.2017.0084).

#### CoCrNi with CSRO

Note: the CSRO structure was annealed at 350 K.

##### The first method

Follow the procedures above, except that

- Use the data file `data.CoCrNi_gsfe_350K` instead
- Change the word `random` to `350K` in line 18 of the file `lmp_mp.in`

##### The second method

Follow the procedures above, except to use the data file `data.CoCrNi_CSRO` generated by the second method.

#### Pure metals

Run the atomsk script, `atomsk_Ni.sh`, which can be found in `CoCrNi/pure_metals/` in this GitHub repository, to build a Ni structure named `data.Ni`, by

	sh atomsk_Ni.sh

Then use the data file and the same potential file to calculate its melting point.

Then follow the same procedure to calculate the melting points of Co and Cr. Use `atomsk_Co.sh` and `atomsk_Cr.sh`.

In each case, remember to modify `lmp_mp.in` accordingly.

Note: In pure metals, Co has an HCP lattice while Cr has a BCC lattice, and so the two `atomsk_*.sh` files build corresponding lattices. However, Co and Cr take the FCC lattice in CoCrNi. We then use `atomsk_Co_FCC.sh` and `atomsk_Cr_FCC.sh` to generate data files `data.Co_FCC` and `data.Cr_FCC`, respectively, and recalculate the melting points. Finally, for the same metal, we take the average melting points of the two lattices as the melting point of this metal.

### BCC MoNbTa

Data files for random MoNbTa and CSRO MoNbTa built by the first method are from [this paper](https://doi.org/10.3390/modelling5010019).

#### Random MoNbTa

Run the simulations with files `lmp_mp.in`, `data.MoNbTa_random`, and `CrMoNbTaVW_Xu2022.eam.alloy` to calculate its melting point. The second file can be found in the directory `MoNbTa/` in this GitHub repository.

Make the following two changes in the file `lmp_mp.in`:

- line 18. Use the correct data file name
- line 24. Change it to `pair_coeff * * CrMoNbTaVW_Xu2022.eam.alloy Mo Nb Ta`

#### MoNbTa with CSRO

Note: the CSRO structure was annealed at 300 K.

Use files `lmp_mp.in`, `data.MoNbTa_CSRO`, and `CrMoNbTaVW_Xu2022.eam.alloy` to calculate its melting point.

Remember to modify `lmp_mp.in` accordingly. Also, try both CSRO data files built by two different methods.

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

Note: the CSRO structure was annealed at 300 K.

Use files `lmp_mp.in`, `data.HfTiZr_CSRO`, and `HfNbTaTiZr_Xu2022.eam.alloy` to calculate its melting point.

Remember to modify `lmp_mp.in` accordingly. Also, try both CSRO data files built by two different methods.

#### Pure metals

Run the atomsk script, `atomsk_Hf.sh`, which can be found in `HfTiZr/pure_metals/` in this GitHub repository, to build a structure named `data.Hf`, by

	sh atomsk_Hf.sh

Then use the data file and the same potential file to calculate its melting point.

Follow the same procedure to calculate the melting points of Ti and Zr. Use `atomsk_Ti.sh` and `atomsk_Zr.sh`.

In each case, modify `lmp_mp.in` accordingly.

## Lattice parameter

Lattice parameters of random and CSRO CoCrNi and MoNbTa were calculated in [a previous paper](https://doi.org/10.3390/modelling5010019). Here we will calculate the lattice parameter of HfTiZr.

### Random HfTiZr

Run a LAMMPS simulation using `lmp_0K.in`, `data.HfTiZr_random`, and `HfNbTaTiZr_Xu2022.eam.alloy`. The simulation will generate a file `data.HfTiZr_min` upon finished.

HfTiZr has two lattice parameters, $a$ and $c$.

$c$ can be calculated by

	lx/16.
	
where

	lx = xhi - xlo

where `xhi` and `xlo` can be found in the first few lines of the data file `data.HfTiZr_min`.

$a$ can be estimated in OVITO by looking into the _x_ axis and measuring the size of the hexagon.

### HfTiZr with CSRO

Repeat the simulation above, but using the data file `data.HfTiZr_CSRO`.

## References

If you use any files from this GitHub repository, please cite

- Wu-Rong Jian, Zhuocheng Xie, Shuozhi Xu, Yanqing Su, Xiaohu Yao, Irene J. Beyerlein, [Effects of lattice distortion and chemical short-range order on the mechanisms of deformation in medium entropy alloy CoCrNi](http://dx.doi.org/10.1016/j.actamat.2020.08.044), Acta Mater. 199 (2020) 352--369
- Saeed Zare Chavoshi, Shuozhi Xu, Saurav Goel, [Addressing the discrepancy of finding equilibrium melting point of silicon using MD simulations](http://dx.doi.org/10.1098/rspa.2017.0084), Proc. R. Soc. A 473 (2017) 20170084
