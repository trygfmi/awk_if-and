#!/bin/bash
# ./start_awk_if-and.sh
# "$(find . -type f -name "start_awk_if-and.sh")"


awk 'NF >= 3 && NF < 5 {print "oneline:"$0}' test.txt

awk '
{
    if (NF >= 3 && NF < 5) {
        print "multiple line:"$0
    }
}
' test.txt
