#!/usr/bin/bash

rm -f *.lmp data.*

a=3.21
c=5.21

atomsk --create hcp $a $c Mg orient [0001] [2-310] [-1-230] -orthogonal-cell -duplicate 16 10 3 data.Mg.cfg lmp

mv data.Mg.lmp data.Mg

rm -f *.cfg