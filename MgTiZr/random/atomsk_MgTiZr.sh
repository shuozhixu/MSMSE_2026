#!/usr/bin/bash

rm -f *.lmp data.*

a=3.15
c=4.98

atomsk --create hcp $a $c Mg orient [0001] [2-310] [-1-230] -orthogonal-cell -duplicate 16 10 3 Mg.cfg

atomsk Mg.cfg -select random 33.33% Mg -sub Mg Ti MgTi.cfg

atomsk MgTi.cfg -select random 50% Mg -sub Mg Zr data.MgTiZr_random.cfg lmp

mv data.MgTiZr_random.lmp data.MgTiZr_random

rm -f *.cfg