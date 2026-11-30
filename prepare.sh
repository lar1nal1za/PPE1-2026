#!/bin/bash

grep -o '[^ ][^ ]*' "$1" | tr '[:upper:]' '[:lower:]' | tr -d '[:punct:]'