#!/bin/bash

NAME=$1

sed -n '/<PP_INPUTFILE>/,/END_PSP/{
  /<PP_INPUTFILE>/b 
  /<\/PP_INPUTFILE>/b 
  ip 
}' $NAME.upf > $NAME.in
