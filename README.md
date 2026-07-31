# Chemical potential difference-aided method

## Foreword

In the literature, there are mainly two ways to build the chemical short-range order (CSRO) structures in non-dilute random alloys:

- In the first method, a hybrid molecular dynamics (MD) / Monte Carlo (MC) simulation, where the MC steps are in NVT ensemble, is conducted until the system energy converges. [Li et al.](https://doi.org/10.1038/s41524-020-0339-0) and [Zheng et al.](https://doi.org/10.1038/s41524-023-01046-z), among others, attempted one MC swap after each MD step, while [Antillon et al.](https://doi.org/10.1016/j.actamat.2020.02.041), [Huang et al.](https://doi.org/10.1016/j.matdes.2021.109560), and [Chen et al.](https://doi.org/10.1038/s41467-021-25264-5), among others, attempted multiple MC steps every multiple MD steps. Let's denote this method as the direct swapping (DS) method.
- The second method consists of two stages. In stage 2, a hybrid MD/MC simulation, where the MC steps are in a variance constrained semi-grand canonical (VC-SGC) ensemble, is conducted to yield the CSRO structure. This approach was proposed by [Sadigh and Erhart](https://doi.org/10.1103/PhysRevB.86.134204). The chemical potenetial differences (CPDs) among elements are needed in the MC steps. Let's denote this method as the CPD-aided method.

The DS method is more straightforward, but takes a long time for the energy to converge. The CPD-aided method is much faster, but identifying the CPDs, which is the stage 1 of this method, can be tricky and costly. One way to execute stage 1 is through brute force using hybrid MD/MC simulations where the MC steps are in semi-grand canonical (SGC) ensemble, see [Utt et al.](https://doi.org/10.1016/j.actamat.2019.12.031), [Jian et al.](http://dx.doi.org/10.1016/j.actamat.2020.08.044), and [Xu et al.](http://dx.doi.org/10.1063/5.0116898), among others. Another way is via the extended Widom's potential distribution method, developed by [Sindzingre et al.](https://doi.org/10.1016/0009-2614(87)87294-9) based on [Widom's original method](https://doi.org/10.1021/j100395a005). In this project, the brute force method is used.

[Chu et al.](https://doi.org/10.1016/j.actamat.2023.119385) combined the two methods, following three steps:

- The DS method was first employed to generate a structure with some CSRO
- Stage 1 of the CPD-aided method is executed, where the CPDs of the CSRO structure were calculated using the extended Widom's method.
- Stage 2 of the CPD-aided method is executed, using the CPDs calculated in stage 1, to obtain the final CSRO structure.

They found that the DS method and the three-step method yielded similar Warren-Cowley (WC) parameters.

This project aims to answer the following three questions related to the CPD-aided method:

- In stage 1, how do parameters, including the temperature, cell size, and choice of the elemental sequence, affect the CPDs?
- If any parameters affect CPDs strongly, does it matter which CPDs are used in stage 2?
	- For example, to generate CSRO structures in stage 2 at 300 K, should we use the CPDs obtained in stage 1 at 300 K or 1500 K?
		- [Chu et al.](https://doi.org/10.1016/j.actamat.2023.119385) used the CPDs obtained at 300 K
		- [Xu et al.](http://dx.doi.org/10.1063/5.0116898) used the CPDs obtained at 1500 K
- Does the elemental sequence used in stage 2 affect the final CSRO structure?

This project will focus on three alloys, face-centered cubic (FCC) CoCrNi,  body-centered cubic (BCC) MoNbTa, and hexagonal close-packed (HCP) HfTiZr. Two embedded-atom method (EAM) potentials are used. The first one is for CoCrNi, `CoCrNi.lammps.eam`, which is in [another GitHub repository](https://github.com/shuozhixu/Modelling_2024). The second one is for the other two alloys, `HfMoNbTaTiVWZr_Mubassira2025.eam.alloy`, which can be found in [a third GitHub repository](https://github.com/shuozhixu/CMS-EAM_2025).

Please read the following journal articles to understand the CSRO generation methods.

- Subah Mubassira, Mahshad Fani, Anshu Raj, Cliff Hirt, Richard S. Brinlee, Amin Poozesh, Wu-Rong Jian, Saeed Zare Chavoshi, Chanho Lee, Shuozhi Xu, [Chemical short-range order and its influence on selected properties of non-dilute random alloys](https://doi.org/10.1016/j.commatsci.2024.113587), Comput. Mater. Sci. 248 (2025) 113587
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

## The first question

### FCC CoCrNi

Run the simulation in stage 1 using `lmp_sgc.in` and `CoCrNi.lammps.eam`. The first file can be found in the `CoCrNi/csro/` directory in this GitHub repository.

Then determine the two CPDs we provide in lines 10 and 11 of `lmp_sgc.in` that would lead to an equal-molar CoCrNi.

#### Effect of the temperature

The default temperature is 300 K, set in line 2 of `lmp_sgc.in`. Change it to other temperatures and recalibrate the two CPDs.

#### Effect of the cell size

The default cell size is 10, set in line 3 of `lmp_sgc.in`. Change it to other sizes and recalibrate the two CPDs.

#### Effect of the elemental sequence

The default elemental sequence is Ni, Co, and Cr, set in line 28 of `lmp_sgc.in`. Change it to other sequences and recalibrate the two CPDs.

### BCC MoNbTa

First, run the simulation in stage 1 using `lmp_sgc.in` and `HfMoNbTaTiVWZr_Mubassira2025.eam.alloy`. The first file can be found in the `MoNbTa/csro/` directory in [another GitHub repository](https://github.com/shuozhixu/Modelling_2024). Note that the default temperature is 1500 K.

Then determine the two CPDs we provide in lines 10 and 11 of `lmp_sgc.in` that would lead to an equal-molar MoNbTa, as a function of temperature, cell size, or elemental sequence.

### HCP HfTiZr

First, run the simulation in stage 1 using `lmp_sgc.in` and `HfMoNbTaTiVWZr_Mubassira2025.eam.alloy`. The first file can be found in the directory `HfTiZr/csro/` in this GitHub repository.

Then determine the two CPDs we provide in lines 10 and 11 of `lmp_sgc.in` that would lead to an equal-molar HfTiZr, as a function of temperature, cell size, or elemental sequence.

<!--## The second question

Th answer is yes, see the CPDs for the 12 MEAs (including CoCrNi, MoNbTa, and HfTiZr) in the file `mu-1500K.txt` in this GitHub repository. They were calculated at 1500 K using a cell size of 10, using the code in [another GitHub repository](https://github.com/BlacklightCraft/nem-explorer). This result highlights the need to calculate the CPDs for each alloy.

## Do our answers to the first two questions hold for other alloys?

-->

## The second question

### FCC CoCrNi

Run the simulation in stage 2 using `lmp_vcsgc.in`, `data.Ni`, and `CoCrNi.lammps.eam`. The first file can be found in the `CoCrNi/csro/` directory in this GitHub repository. For the second file, we first run `atomsk_Ni.sh` in the `CoCrNi/pure_metals/` directory in [another GitHub repository](https://github.com/shuozhixu/CMS-EAM_2025) to generate a new file `data.Ni`. Then we modify the file `data.Ni`:

- Line 4. Change the first number `1` to `3`
- Line 12 contains the atomic atomic mass (also known as atomic weight) of Ni. Add two lines after it, i.e.,

		Masses
		
		1   58.693    # Ni
		2   58.933    # Co
		3   51.996    # Cr
		
		Atoms # atomic

Refer to [this page](https://en.wikipedia.org/wiki/List_of_chemical_elements) for the atomic mass of an element.

Another file we may need to modify is `lmp_vcsgc.in`. In line 68, the default cutoff distance for the coordination number calculation is 3 &#8491;. Let's denote this cutoff distance as _d_<sub>nn</sub>. For solid pure metals, _d_<sub>nn</sub> can be any number between the first nearest neighbor (1NN) distance and the second nearest neighbor (2NN) distance. For liquid pure metals or (either solid or liquid) alloys, however, _d_<sub>nn</sub> should be the local minimum between the 1NN peak and the 2NN peak on the [radial distribution function plot](https://www.ovito.org/docs/current/reference/pipelines/modifiers/radial_distribution_function.html). Note that the 1NN (or 2NN) distance and 1NN (or 2NN) peak are not necessarily the same, although they should be close. As a result, we may use the mean of the 1NN distance and 2NN distance as _d_<sub>nn</sub>. At this point, we don't know what the 1NN and 2NN distances are for the CSRO structure. But, we could use those distances for the solid random structure because CSRO does not significantly affect the lattice parameter.

It follows that we provide different sets of CPDs calculated earlier to the `lmp_vcsgc.in` file to generate different CSRO structures and `cn.out` files. Note that opposite values of CPDs should be used in the `lmp_vcsgc.in` file, following [a previous project](https://github.com/shuozhixu/Modelling_2024). Eventually, we will compare the WC parameters obtained here with those obtained through [the DS method](https://github.com/shuozhixu/CMS-EAM_2025). 

<!--It is also interesting to see how different sets of CPDs affect the acceptance rate in the MC steps in stage 2. For that, we can open the log file and find the first block of data. Then the acceptance rate can be calculated by summing up all `f_mc[1]` between step _N_<sub>1</sub> and step _N_<sub>2</sub> and divide it by the sum of all `f_mc[1]` and `f_mc[2]` between step _N_<sub>1</sub> and step _N_<sub>2</sub>, i.e.,

$\sum$ f_mc[1] / $\sum$ (f_mc[1] + f_mc[2])

where _N_<sub>1</sub> = 0 and _N_<sub>2</sub> = 3000, or _N_<sub>1</sub> = 1197000 and _N_<sub>2</sub> = 1200000.-->

To calculate their WC parameters, build a new directory named `WCP` and move two files there: `cn.out` and `csro.sh`. The second file can be found in the `wc/` directory in this GitHub repository.

Open `cn.out` and go to the first line where the third value peaks. Then in the next few lines, the third value decreases to zero while the fourth value reaches a constant. Look at the range of the second value of each line for which the third value is zero. Make sure that _d_<sub>NN</sub> identified earlier falls into that range. If yes, edit line 13 of `csro.sh` and change `3.0` to _d_<sub>NN</sub>. If not, use an appropriate _d_<sub>NN</sub> in the file `lmp_vcsgc.in` and rerun the hybrid MD/MC simulation in the VC-SGC ensemble. In any case, the same _d_<sub>NN</sub> should be used in the file `lmp_vcsgc.in` and the file `csro.sh`.

Once all is good, run

	sh csro.sh
	
Then we will find a file named `csro.a1.dat`, which is what we need. The 2nd to 13th numbers in that file are &alpha;\_AA, &alpha;\_AB, &alpha;\_AC, &alpha;\_BA, &alpha;\_BB, &alpha;\_BC, &alpha;\_CA, &alpha;\_CB, and &alpha;\_CC, respectively. These are WC parameters. Since the MEA is CoCrNi, A, B, and C are Ni, Co, and Cr, respectively. Note that the WC parameters are calculated within the 1NN shell, which effectively equals the sphere within the 1NN distance. If we were to account for the 2NN (or higher) WC parameters, a shell, instead of a sphere, should be used.

### BCC MoNbTa

Run the simulation in stage 2 using `lmp_vcsgc.in`, `data.Mo`, and `HfMoNbTaTiVWZr_Mubassira2025.eam.alloy`. The first file can be found in the `MoNbTa/csro/` directory in [another GitHub repository](https://github.com/shuozhixu/Modelling_2024). For the second file, it can be generated and modified following [another GitHub repository](https://github.com/shuozhixu/Modelling_2024).

Then we determine the effect of CPDs on WC parameters. Again, in `lmp_vcsgc.in`, we should use the CPD values that are opposite to what were identified in stage 1.

### HCP HfTiZr

Run the simulation in stage 2 using `lmp_vcsgc.in`, `data.Hf`, and `HfMoNbTaTiVWZr_Mubassira2025.eam.alloy`. The first file can be found in the `HfTiZr/csro/` directory in this GitHub repository. For the second file, we first run `atomsk_Hf.sh` in the `HfTiZr/pure_metals/` directory in [another GitHub repository](https://github.com/shuozhixu/CMS-EAM_2025) to generate a new file `data.Hf`. Then we modify the file `data.Hf`:

- Line 4. Change the first number `1` to `3`
- Line 12 contains the atomic atomic mass of Hf. Add two lines after it, i.e.,

		Masses
		
		1   178.49    # Hf
		2   47.867    # Ti
		3   91.224    # Zr
		
		Atoms # atomic

Then we determine the effect of CPDs on WC parameters. Again, in `lmp_vcsgc.in`, we should use the CPD values that are opposite to what were identified in stage 1.

<!--For each of the other 18 BCC alloys, we will test chemical potential differences calculated at 300 K and 1500 K, respectively.

### Build the CSRO structure

Here, we build the CSRO structures using the SGC method for all 18 BCC MEAs.

Take NbTiZr as an example. First, modify the file `atomsk_Mo.sh` in the `MoNbTa/csro/` directory in [another GitHub repository](https://github.com/shuozhixu/Modelling_2024).

- Replace `Mo` with the first element in the MEA, i.e., `Nb`

After we run the modified atomsk script, we will find a new file `data.Nb`. Make two changes to that file:

- Line 4. Change the first number `1` to `3`
- Line 12 contains the atomic atomic mass (also known as atomic weight) of Nb. Add two lines after it, i.e.,

		Masses
		
		1   92.9063   # Nb
		2   47.867    # Ti
		3   91.224    # Zr
		
		Atoms # atomic

Refer to [this page](https://en.wikipedia.org/wiki/List_of_chemical_elements) for the atomic mass of an element.

Then, modify the file `lmp_vcsgc.in` in the `MoNbTa/csro/` directory in [another GitHub repository](https://github.com/shuozhixu/Modelling_2024).

- Replace all `Mo`, `Nb`, and `Ta` with `Nb`, `Ti`, and `Zr`, respectively; the replacement should be case-sensitive, e.g., don’t replace `mo` in the word `thermo` with another element
- Change line 29 to
	`pair_coeff * * HfMoNbTaTiVWZr_Mubassira2025.eam.alloy Nb Ti Zr`
- Change the two chemical potential differences in lines 10 and 11 to the opposite of the values identified earlier

Next, run LAMMPS simulation using `lmp_vcsgc.in`, `data.Nb` and `HfMoNbTaTiVWZr_Mubassira2025.eam.alloy`. Again, when necessary, modify the batch file to include the correct input file name.-->

## The third question

Answering this question requires taking steps very similar to that for the second question. Rather than changing the CPDs, we change the elemental sequence in line 29 of `lmp_vcsgc.in`.

## Reference

If you use any files from this GitHub repository, please cite

- Wu-Rong Jian, Zhuocheng Xie, Shuozhi Xu, Yanqing Su, Xiaohu Yao, Irene J. Beyerlein, [Effects of lattice distortion and chemical short-range order on the mechanisms of deformation in medium entropy alloy CoCrNi](http://dx.doi.org/10.1016/j.actamat.2020.08.044), Acta Mater. 199 (2020) 352--369