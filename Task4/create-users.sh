#!/bin/bash

set -e

kubectl config set-credentials security --username=security --password=123451
kubectl config set-credentials devops --username=devops --password=qwertyq
kubectl config set-credentials developer --username=developer --password=asdfga
kubectl config set-credentials support --username=support --password=zxcvbz
kubectl config set-credentials banalyst --username=banalyst --password=qazwsx
kubectl config set-credentials product --username=product --password=edcrfv