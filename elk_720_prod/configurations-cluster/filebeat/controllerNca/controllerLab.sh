#!/bin/bash
frecuency=1

while  true; do

#lab
dateModLab723=$(curl -sI http://hylua723.ternium.techint.net:7778/logsnca/lab/hylca/wl/subsistema.log.1 | grep -i Last-Modified)
dateModLab724=$(curl -sI http://hylua724.ternium.techint.net:7778/logsnca/lab/hylca/wl/subsistema.log.1 | grep -i Last-Modified)
dateModLab725=$(curl -sI http://hylua725.ternium.techint.net:7778/logsnca/lab/hylca/wl/subsistema.log.1 | grep -i Last-Modified)
dateModLab726=$(curl -sI http://hylua726.ternium.techint.net:7778/logsnca/lab/hylca/wl/subsistema.log.1 | grep -i Last-Modified)


#si la fecha de modificación es distinta a la anterior entonces copio el archivo

#Lab 723
if [[ "$lastModLab723" == "$dateModLab723" ]]
then
 echo "LAB son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua723/lab http://hylua723.ternium.techint.net:7778/logsnca/lab/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua723/lab -type f -mmin +30 -exec rm -f {} \;
 }
fi

#Lab 724
if [[ "$lastModLab724" == "$dateModLab724" ]]
then
 echo "LAB son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua724/lab http://hylua724.ternium.techint.net:7778/logsnca/lab/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua724/lab -type f -mmin +30 -exec rm -f {} \;
 }
fi

#Lab 725
if [[ "$lastModLab725" == "$dateModLab725" ]]
then
 echo "LAB son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua725/lab http://hylua725.ternium.techint.net:7778/logsnca/lab/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua725/lab -type f -mmin +30 -exec rm -f {} \;
 }
fi

#Lab 726
if [[ "$lastModLab726" == "$dateModLab726" ]]
then
 echo "LAB son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua726/lab http://hylua726.ternium.techint.net:7778/logsnca/lab/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua726/lab -type f -mmin +30 -exec rm -f {} \;
 }
fi

lastModLab723=$dateModLab723
lastModLab724=$dateModLab724
lastModLab725=$dateModLab725
lastModLab726=$dateModLab726

sleep $frecuency
done
