#!/bin/bash
frecuency=1

while  true; do

#ofa
dateModOfa723=$(curl -sI http://hylua723.ternium.techint.net:7778/logsnca/ofa/hylca/wl/subsistema.log.1 | grep -i Last-Modified)
dateModOfa724=$(curl -sI http://hylua724.ternium.techint.net:7778/logsnca/ofa/hylca/wl/subsistema.log.1 | grep -i Last-Modified)
dateModOfa725=$(curl -sI http://hylua725.ternium.techint.net:7778/logsnca/ofa/hylca/wl/subsistema.log.1 | grep -i Last-Modified)
dateModOfa726=$(curl -sI http://hylua726.ternium.techint.net:7778/logsnca/ofa/hylca/wl/subsistema.log.1 | grep -i Last-Modified)

#si la fecha de modificación es distinta a la anterior entonces copio el archivo

#ofa 723
if [[ "$lastModOfa723" == "$dateModOfa723" ]]
then
 echo "OFA son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua723/ofa http://hylua723.ternium.techint.net:7778/logsnca/ofa/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua723/ofa -type f -mmin +30 -exec rm -f {} \;
 }
fi

#ofa 724
if [[ "$lastModOfa724" == "$dateModOfa724" ]]
then
 echo "OFA son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua724/ofa http://hylua724.ternium.techint.net:7778/logsnca/ofa/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua724/ofa -type f -mmin +30 -exec rm -f {} \;
 }
fi

#ofa 725
if [[ "$lastModOfa725" == "$dateModOfa725" ]]
then
 echo "OFA son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua725/ofa http://hylua725.ternium.techint.net:7778/logsnca/ofa/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua725/ofa -type f -mmin +30 -exec rm -f {} \;
 }
fi

#ofa 726
if [[ "$lastModOfa726" == "$dateModOfa726" ]]
then
 echo "OFA son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua726/ofa http://hylua726.ternium.techint.net:7778/logsnca/ofa/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua726/ofa -type f -mmin +30 -exec rm -f {} \;
 }
fi

lastModOfa723=$dateModOfa723
lastModOfa724=$dateModOfa724
lastModOfa725=$dateModOfa725
lastModOfa726=$dateModOfa726

sleep $frecuency
done
