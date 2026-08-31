#!/bin/bash

NAME=$1
NAME=${NAME%.out}

echo $NAME
sed -n '/Begin\ PSP_UPF/,/END_PSP/{
  /Begin\ PSP_UPF/b 
  /END_PSP/b 
  p 
}' $NAME.out > $NAME.upf
