# Chemical short-range order

## Foreword

In the literature, there are mainly two ways to build the chemical short-range order (CSRO) structures in multi-principal element alloys (MPEAs):

- In the first method, a hybrid molecular dynamics (MD) / Monte Carlo (MC) simulation in a variance constrained semi-grand canonical (VC-SGC) ensemble is conducted to yield the CSRO structure. This approach was proposed by [Sadigh and Erhart](https://doi.org/10.1103/PhysRevB.86.134204). The chemical potenetial differences among elements, which are needed in the VC-SGC simulation, were calculated in hybrid MD/MC simulations in semi-grand canonical (SGC) ensemble by [Jian et al.](http://dx.doi.org/10.1016/j.actamat.2020.08.044) and [Xu et al.](http://dx.doi.org/10.1063/5.0116898), among others. Let's denote this method as the SGC method.
- In the second method, a hybrid MD/MC simulation in NPT ensemble is conducted until the system energy converges. [Li et al.](https://doi.org/10.1038/s41524-020-0339-0) and [Zheng et al.](https://doi.org/10.1038/s41524-023-01046-z), among others, attempted one MC swap after each MD step, while [Antillon et al.](https://doi.org/10.1016/j.actamat.2020.02.041), [Huang et al.](https://doi.org/10.1016/j.matdes.2021.109560), and [Chen et al.](https://doi.org/10.1038/s41467-021-25264-5), among others, attempted multiple MC steps every multiple MD steps. Let's denote this method as the NPT method.

The NPT method is more accurate, but it takes a long time for the energy to converge. The SGC method is much faster, but identifying the chemical potential differences can be tricky and costly. One way to identify the chemical potential differences is through trial-and-error, e.g., see [Utt et al.](https://doi.org/10.1016/j.actamat.2019.12.031) and [Jian et al.](http://dx.doi.org/10.1016/j.actamat.2020.08.044)

[Please read dozens of papers and answer this: are these the only two methods?]

[Chu et al.](https://doi.org/10.1016/j.actamat.2023.119385) combined the two methods, following three steps:

- The NPT method was first employed to generate a structure with some CSRO
- Widom's potential distribution theorem, developed by [Sindzingre et al.](https://doi.org/10.1016/0009-2614(87)87294-9) and described in details in Appendix A of [Antillon and Ghazisaeidi](https://doi.org/10.1103/PhysRevE.101.063306), was then applied to calculate the chemical potential differences of the CSRO structure
- The chemical potential differences are then adopted in VC-SGC simulations to obtain the final CSRO structure.

They found that the NPT method and the combined method yielded similar Warren-Cowley (WC) parameters.

The purpose of this project is to answer the following six questions:

- Are chemical potential differences unique for a specific MEA?
- Does the chemical potential difference between the same two elements vary across different MEAs?
- How does the selected temperature and/or the cell size in SGC ensemble affect the chemical potential differences?
- If we were to generate the CSRO structure at 300 K in VC-SGC ensemble, which chemical potential differences should we use? For example, should we use the chemical potential differences obtained at 300 K or 1500 K in SGC ensemble?
	- [Chu et al.](https://doi.org/10.1016/j.actamat.2023.119385) used the chemical potential differences obtained at 300 K
	- [Xu et al.](http://dx.doi.org/10.1063/5.0116898) used the chemical potential differences obtained at 1500 K
- Using Widom's theorem, is the chemical potential difference the same between a random structure and a CSRO structure?
- Is the chemical potential difference calculated by the trial-and-error method on the random structure the same as that by Widom's theorem?

Please read the following journal articles to understand the CSRO generation methods.

- Subah Mubassira, Wu-Rong Jian, Shuozhi Xu, [Effects of chemical short‑range order and temperature on basic structure parameters and stacking fault energies in multi‑principal element alloys](https://doi.org/10.3390/modelling5010019), Modelling 5 (2024) 352--366
- Shuozhi Xu, Wu-Rong Jian, Irene J. Beyerlein, [Ideal simple shear strengths of two HfNbTaTi-based quinary refractory multi-principal element alloys](http://dx.doi.org/10.1063/5.0116898), APL Mater. 10 (2022) 111107
- Kevin Chu, Edwin Antillon, Colin Stewart, Keith Knipling, Patrick Callahan, Sanne Wu, David Rowenhorst, David L. McDowell, [Investigation of chemical short range order strengthening in a model Fe–12Ni–18Cr (at.%) stainless steel alloy: A modeling and experimental study](https://doi.org/10.1016/j.actamat.2023.119385), Acta Mater. 261 (2023) 119385
- Wu-Rong Jian, Zhuocheng Xie, Shuozhi Xu, Yanqing Su, Xiaohu Yao, Irene J. Beyerlein, [Effects of lattice distortion and chemical short-range order on the mechanisms of deformation in medium entropy alloy CoCrNi](http://dx.doi.org/10.1016/j.actamat.2020.08.044), Acta Mater. 199 (2020) 352--369

## LAMMPS

In this project, LAMMPS simulations will be run on both [OSCER](http://www.ou.edu/oscer.html) and [Bridges-2](https://www.psc.edu/resources/bridges-2). On the two clusters, the existing LAMMPS package likely does not come with many packages. To finish this project, at least two packages are needed:

- MANYBODY package. This is to use the manybody potential such as the embedded-atom method potential.
- MC package. This is to generate materials with chemical short-range order at a given temperature. [This paper](http://dx.doi.org/10.1103/PhysRevB.85.184203) and [this paper](https://doi.org/10.1103/PhysRevB.86.134204) should be cited if one uses this package.

To build LAMMPS on OSCER with these two packages, please refer to [another GitHub repository](https://github.com/shuozhixu/Modelling_2024). To build LAMMPS on Bridges-2 with these two packages, use the file `lmp_mbmc.sh`. First, cd to any directory on Bridges-2, e.g., \$HOME, then

	sh lmp_mbmc.sh

Note that the second command in `lmp_mbmc.sh` will load three modules. If one cannot load them, try `module purge` first.

Once the `sh` run is finished, we will find a file `lmp_mpi` in the `lammps_mbmc/src` directory on Bridges-2. And that is the LAMMPS executable with MANYBODY and MC packages.

Jobs on OSCER can be submitted using sbatch files from [LAMMPSatOU](https://github.com/ANSHURAJ11/LAMMPSatOU); those on Bridges-2 can be submitted using `lmp_psc.batch` in this GitHub repository.

A series of medium entropy alloys (MEAs), in face-centered cubic (FCC), body-centered cubic (BCC), or hexagonal close-packed (HCP) lattices, will be considered.

## The first question

We will use NbTaTi and TaVW as examples. This is done in [another project](https://github.com/tannercabaniss/Comp_Mat_Sci_Proj_Help). If the answer is no, do they lead to CSRO structures with different WC parameters?

## The second question

Th answer is yes, see the chemical potential differences for a series of MEAs in the file `mu.txt` in this GitHub repository. They were calculated at 1500 K using a cell size of 10. They were calculated by following the following steps. Take HfNbTa as an example.

### Chemical potential differences

Among the 18 MEAs, the chemical potential differences for 12 MEAs can be found in the file `mu.txt` in this GitHub repository.

Here, we calculate the two chemical potential differences for each of the remaining 6 MEAs: HfNbTa, MoTaTi, MoNbV, MoNbW, MoTaV, NbTaV.

First, modify the file `lmp_sgc.in` in the `MoNbTa/csro/` directory in [a previous GitHub repository](https://github.com/shuozhixu/Modelling_2024). Take HfNbTa as an example:

- Replace all `Mo`, `Nb`, and `Ta` with `Hf`, `Nb`, and `Ta`, respectively; the replacement should be case-sensitive, e.g., don’t replace `mo` in the word `thermo` with another element
- Change line 28 to
	`pair_coeff * * HfMoNbTaTiVWZr_Zhou04.eam.alloy Hf Nb Ta`

Submit the job using `lmp_sgc.in` and `HfMoNbTaTiVWZr_Zhou04.eam.alloy`. The last two files can be found in this GitHub repository. Whenever necessary, modify `lmp_psc.batch` to include the correct input file name in line 30.

### Build the CSRO structure

Here, we build the CSRO structures using the SGC method for the remaining 17 MEAs.

First, modify the file `atomsk_Mo.sh` in the `MoNbTa/csro/` directory in [another GitHub repository](https://github.com/shuozhixu/Modelling_2024).

- Replace `Mo` with the first element in the MEA, i.e., `Hf`

After we run the modified atomsk script, we will find a new file `data.Hf`. Make two changes to that file:

- Line 4. Change the first number `1` to `3`
- Line 12 contains the atomic atomic mass (also known as atomic weight) of Nb. Add two lines after it, i.e.,

		Masses
		
		1   178.49    # Hf
		2   92.9063   # Nb
		3   180.95    # Ta
		
		Atoms # atomic

Use [this page](https://en.wikipedia.org/wiki/List_of_chemical_elements) to find out the atomic mass of an element.

Then, modify the file `lmp_vcsgc.in` in the `MoNbTa/csro/` directory in the other GitHub repository.

- Replace all `Mo`, `Nb`, and `Ta` with `Hf`, `Nb`, and `Ta`, respectively; the replacement should be case-sensitive, e.g., don’t replace `mo` in the word `thermo` with another element
- Change line 29 to
	`pair_coeff * * HfMoNbTaTiVWZr_Zhou04.eam.alloy Hf Nb Ta`
- Change the two chemical potential differences in lines 10 and 11 to the opposite of the values identified earlier

Next, run LAMMPS simulation using `lmp_vcsgc.in`, `data.Hf` and `HfMoNbTaTiVWZr_Zhou04.eam.alloy`. Again, when necessary, modify `lmp_psc.batch` to include the correct input file name in line 30.


## The third and fourth questions

To answer the fourth question, we can compare the WC parameters obtained through each set of chemical potential differences (which are used in the SGC method) with those obtained through the NPT method.

### The SGC method

#### FCC CoCrNi

Run hybrid MD/MC simulations in SGC ensemble using `lmp_sgc.in` and `CoCrNi.lammps.eam`. The first file can be found in the `CoCrNi/csro/` directory in this GitHub repository while the second file can be found in [another GitHub repository](https://github.com/shuozhixu/Modelling_2024).

Then determine the two chemical energy differences we provide in lines 10 and 11 of `lmp_sgc.in` that would lead to an equal-molar CoCrNi.

##### Effect of temperature on chemical potential differences in SGC ensemble

The default temperature is 1500 K, set in line 2 of `lmp_sgc.in`. Change it to another temperature and recalibrate the two chemical energy differences. How do they change with the temperature? Should the temperature be sufficiently high for the two chemical energy differences to converge? If yes, how high should the temperature be? For example, half the melting point?

##### Effect of cell size on chemical potential differences in SGC ensemble

The default cell size is 10, set in line 3 of `lmp_sgc.in`. Change it to another size and recalibrate the two chemical energy differences. How do they change with the size?

##### Effect of chemical potential differences on WC parameters in VC-SGC ensemble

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

#### BCC MoNbTa

First, run hybrid MD/MC simulations in SGC ensemble using `lmp_sgc.in` and `CrMoNbTaVW_Xu2022.eam.alloy`. The first file can be found in the `MoNbTa/csro/` directory in this GitHub repository. The second file can be found in [another GitHub repository](https://github.com/shuozhixu/CMS_2022).

Then determine the two chemical energy differences we provide in lines 10 and 11 of `lmp_sgc.in` that would lead to an equal-molar MoNbTa, as a function of temperature and cell size.

Second, run hybrid MD/MC simulations in VC-SGC ensemble using `lmp_vcsgc.in`, `data.Mo`, and `CrMoNbTaVW_Xu2022.eam.alloy`. The first file can be found in the `MoNbTa/csro/` in this GitHub repository. For the second file, we first run `atomsk_Mo.sh` in the `MoNbTa/pure_metals/` directory in this GitHub repository to generate a new file `data.Mo`. Then we modify the file `data.Mo` following [another GitHub repository](https://github.com/shuozhixu/Modelling_2024).

Then we determine the effect of chemical potential differences on WC parameters.

#### HCP HfTiZr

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

### The NPT method

Similar to the SGC method, in each alloy, we need to make sure that the cutoff distance in line 42 of `lmp_mcnpt.in` is correct.

#### FCC CoCrNi

Run a hybrid MD/MC simulation in NPT ensemble using `lmp_mcnpt.in`, `data.CoCrNi_gsfe_random`, and `CoCrNi.lammps.eam`. The first file can be found in the `CoCrNi/csro/` directory, while the second in the `CoCrNi/random/` directory, both in this GitHub repository.

The simulation will generate two files: `data.CoCrNi_CSRO` and `cn.out`. Use the second file to calculate the WC parameters. Also use the log file to plot the evolution of `pe` with respect to steps.

#### BCC MoNbTa

Run a hybrid MD/MC simulation in NPT ensemble using `lmp_mcnpt.in`, `data.MoNbTa_random`, and `CrMoNbTaVW_Xu2022.eam.alloy`. The first file can be found in the `MoNbTa/csro/` directory, while the second in the `MoNbTa/random/`, both in this GitHub repository.

The simulation will generate two files: `data.MoNbTa_CSRO` and `cn.out`. Use the second file to calculate the WC parameters. Also use the log file to plot the evolution of `pe` with respect to steps.

#### HCP HfTiZr

Run a hybrid MD/MC simulation in NPT ensemble using `lmp_mcnpt.in`, `data.HfTiZr_random`, and `HfNbTaTiZr_Xu2022.eam.alloy`. The first file can be found in the `HfTiZr/csro/` directory, while the second can be generated by `atomsk_HfTiZr.sh` in the `HfTiZr/random/` directory, both in this GitHub repository.

The simulation will generate two files: `data.HfTiZr_CSRO` and `cn.out`. Use the second file to calculate the WC parameters. Also use the log file to plot the evolution of `pe` with respect to steps.

## Reference

If you use any files from this GitHub repository, please cite

- Wu-Rong Jian, Zhuocheng Xie, Shuozhi Xu, Yanqing Su, Xiaohu Yao, Irene J. Beyerlein, [Effects of lattice distortion and chemical short-range order on the mechanisms of deformation in medium entropy alloy CoCrNi](http://dx.doi.org/10.1016/j.actamat.2020.08.044), Acta Mater. 199 (2020) 352--369
