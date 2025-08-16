#!/usr/bin/bash

docker run -itd --name install-svm -v /home/cisco/installers:/data dockerhub.cisco.com/robot-dockerprod/cw-installer:cw-na-cnc-advantage-svm-7.1.0-48-releasecnc710-250606

docker exec -it install-svm /opt/installer/cw-installer.sh install -s -y -m /data/svm/deployment_svm.tfvars -o /data/svm/cnc-advantage-single-node-deployment-7.1.0-48.ova

docker rm -f install-svm

