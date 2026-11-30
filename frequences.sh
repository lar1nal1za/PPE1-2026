#!/bin/bash

nb=${2:-25}
bash prepare.sh "$1" | sort | uniq -c | sort -nr | head -n "$nb"

