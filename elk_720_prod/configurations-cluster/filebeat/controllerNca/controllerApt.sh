#!/bin/bash
frecuency=1

while  true; do

#apt
dateModApt723=$(curl -sI http://hylua723.ternium.techint.net:7778/logsnca/apt/hylca/wl/subsistema.log.1 | grep -i Last-Modified)
dateModApt724=$(curl -sI http://hylua724.ternium.techint.net:7778/logsnca/apt/hylca/wl/subsistema.log.1 | grep -i Last-Modified)
dateModApt725=$(curl -sI http://hylua725.ternium.techint.net:7778/logsnca/apt/hylca/wl/subsistema.log.1 | grep -i Last-Modified)
dateModApt726=$(curl -sI http://hylua726.ternium.techint.net:7778/logsnca/apt/hylca/wl/subsistema.log.1 | grep -i Last-Modified)


#si la fecha de modificación es distinta a la anterior entonces copio el archivo

#APT 723
if [[ "$lastModApt723" == "$dateModApt723" ]]
then
 echo "APT son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua723/apt http://hylua723.ternium.techint.net:7778/logsnca/apt/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua723/apt -type f -mmin +30 -exec rm -f {} \;
 }
fi
#APT 724
if [[ "$lastModApt724" == "$dateModApt724" ]]
then
 echo "APT son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua724/apt http://hylua724.ternium.techint.net:7778/logsnca/lin/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua724/apt -type f -mmin +30 -exec rm -f {} \;
 }
fi
#APT 725
if [[ "$lastModApt725" == "$dateModApt725" ]]
then
 echo "APT son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua725/apt http://hylua725.ternium.techint.net:7778/logsnca/apt/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua725/apt -type f -mmin +30 -exec rm -f {} \;
 }
fi
#APT 726
if [[ "$lastModApt726" == "$dateModApt726" ]]
then
 echo "APT son iguales"
else
 {
  echo "copiando archivo"
  wget -P /data/logstemporales/hylua726/apt http://hylua726.ternium.techint.net:7778/logsnca/apt/hylca/wl/subsistema.log.1
  find /data/logstemporales/hylua726/apt -type f -mmin +30 -exec rm -f {} \;
 }
fi

lastModApt723=$dateModApt723
lastModApt724=$dateModApt724
lastModApt725=$dateModApt725
lastModApt726=$dateModApt726

sleep $frecuency
done
