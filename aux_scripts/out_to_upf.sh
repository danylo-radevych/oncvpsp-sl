#!/bin/bash

NAME=$1

sed -n '/Begin\ PSP_UPF/,/END_PSP/{ /Begin\ PSP_UPF/b; /END_PSP/b; p; }' $NAME.out > $NAME.upf
#git add $NAME.upf; git commit $NAME.upf -m "added"
