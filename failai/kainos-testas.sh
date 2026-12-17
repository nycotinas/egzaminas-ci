#!/bin/bash

tikrinti() {
    local arg="$1"
    local laukiamas="$2"
    local gautas

    if [ -z "$arg" ]; then
        gautas=$(./kaina.sh 2>&1)
    else
        gautas=$(./kaina.sh "$arg" 2>&1)
    fi

    if [ "$gautas" != "$laukiamas" ]; then
        echo "Klaida su argumentu '$arg': laukta '$laukiamas', gauta '$gautas'"
        exit 1
    fi
}
	
tikrinti "0" "0"
tikrinti "30" "0"
tikrinti "31" "2"
tikrinti "120" "2"
tikrinti "121" "5"
tikrinti "" "naudojimas: $kaina minutes"

echo "Kainos patikros pavyko"
exit 0
