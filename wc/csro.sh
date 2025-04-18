#!/bin/bash

aveC=0.33333333333333

echo "step a_AA a_AB a_AC a_BA a_BB a_BC a_CA a_CB a_CC" > csro.a1.dat

for file in cn.out
do
    s=$(echo "$file" | cut -d'.' -f2)
    echo $s
    awk -v stp=$s -v c=$aveC \
        '{
            if(FNR > 4 && $2 >= 3.0){
                a_AA = ($6/$4 - c) / (1 - c);
                a_AB = 1 - $8/$4/c;
                a_AC = 1 - $10/$4/c;
                a_BA = 1 - $12/$4/c;
                a_BB = ($14/$4 - c) / (1 - c);
                a_BC = 1 - $16/$4/c;
                a_CA = 1 - $18/$4/c;
                a_CB = 1 - $20/$4/c;
                a_CC = ($22/$4 - c) / (1 - c);
                printf "%d %.10f %.10f %.10f %.10f %.10f %.10f %.10f %.10f %.10f\n", stp, a_AA, a_AB, a_AC, a_BA, a_BB, a_BC, a_CA, a_CB, a_CC; 
                exit;
            }
        }' < $file >> tmp1
done

sort -gk1 tmp1 >> csro.a1.dat
rm tmp1