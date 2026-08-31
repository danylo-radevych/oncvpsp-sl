#!/bin/bash

NAME=$1
NAME=${NAME%.upf}

echo $NAME
sed -n '/<PP_INPUTFILE>/,/<\/PP_INPUTFILE>/{
  /<PP_INPUTFILE>/b 
  /<\/PP_INPUTFILE>/b 
  p 
}' $NAME.upf > $NAME.dat
