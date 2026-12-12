#!/bin/bash
fichero="$1"
head -n 20000 "$fichero" > "${fichero}.cut"
