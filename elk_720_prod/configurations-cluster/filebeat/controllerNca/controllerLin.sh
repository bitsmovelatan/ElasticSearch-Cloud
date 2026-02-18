#!/bin/bash
frecuency=1

while  true; do

#lin
dateModLin723=$(curl -sI http://hylua723.ternium.techint.net:7778/logsnca/lin/hylca/wl/subsistema.log.1 | grep -i Last-Modified)
dateModLin724=$(curl -sI http://hylua724.ternium.techint.net:7778/logsnca/lin/hylca/wl/subsistema.log.1 | grep -i Last-Modified)
dateModLin725=$(curl -sI http://hylua725.ternium.techint.net:7778/logsnca/lin/hylca/wl/subsistema.log.1 | grep -i Last-Modified)
dateModLin726=$(curl -sI http://hylua726.ternium.techint.net:7778/logsnca/lin/hylca/wl/subsistema.log.1 | grep -i Last-Modified)

#si la fecha de modificación es distinta a la anterior entonces copio el archivo

#LIN 723
if [[ "$lastModLin723" == "$dateModLin723" ]]
then
 echo "LIN son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua723/lin http://hylua723.ternium.techint.net:7778/logsnca/lin/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua723/lin -type f -mmin +30 -exec rm -f {} \;
 }
fi

#LIN 724
if [[ "$lastModLin724" == "$dateModLin724" ]]
then
 echo "LIN son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua724/lin http://hylua724.ternium.techint.net:7778/logsnca/lin/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua724/lin -type f -mmin +30 -exec rm -f {} \;
 }
fi

#LIN 725
if [[ "$lastModLin725" == "$dateModLin725" ]]
then
 echo "LIN son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua725/lin http://hylua725.ternium.techint.net:7778/logsnca/lin/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua725/lin -type f -mmin +30 -exec rm -f {} \;
 }
fi

#LIN 726
if [[ "$lastModLin726" == "$dateModLin726" ]]
then
 echo "LIN son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua726/lin http://hylua726.ternium.techint.net:7778/logsnca/lin/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua726/lin -type f -mmin +30 -exec rm -f {} \;
 }
fi

lastModLin723=$dateModLin723
lastModLin724=$dateModLin724
lastModLin725=$dateModLin725
lastModLin726=$dateModLin726

sleep $frecuency
done
